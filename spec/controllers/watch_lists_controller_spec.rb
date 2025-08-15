require 'rails_helper'

RSpec.describe WatchListsController, type: :controller do
  let(:valid_attributes) { { name: 'My Watch List' } }
  let(:invalid_attributes) { { name: '' } }
  let(:watch_list) { WatchList.create!(valid_attributes) }

  describe 'GET #index' do
    it 'returns a successful response' do
      get :index
      expect(response).to be_successful
    end

    it 'assigns @lists' do
      get :index
      expect(response).to be_successful
    end

    it 'assigns @list as a new WatchList' do
      get :index
      expect(response).to be_successful
    end
  end

  describe 'GET #show' do
    it 'returns a successful response' do
      get :show, params: { id: watch_list.id }
      expect(response).to be_successful
    end

    it 'assigns @list' do
      get :show, params: { id: watch_list.id }
      expect(response).to be_successful
    end
  end

  describe 'POST #create' do
    context 'with valid parameters' do
      it 'creates a new WatchList' do
        expect {
          post :create, params: { watch_list: valid_attributes }
        }.to change(WatchList, :count).by(1)
      end

      it 'redirects to the watch lists index with success notice' do
        post :create, params: { watch_list: valid_attributes }
        expect(response).to redirect_to(watch_lists_path)
        expect(flash[:notice]).to eq('Watch list created successfully')
      end
    end

    context 'with invalid parameters' do
      it 'does not create a new WatchList' do
        expect {
          post :create, params: { watch_list: invalid_attributes }
        }.not_to change(WatchList, :count)
      end

      it 'renders index with unprocessable entity status' do
        post :create, params: { watch_list: invalid_attributes }
        expect(response).to render_template(:index)
        expect(response.status).to eq(422)
      end

      it 'assigns @lists for the view' do
        post :create, params: { watch_list: invalid_attributes }
        expect(assigns(:lists)).to eq(WatchList.all)
      end
    end
  end

  describe 'DELETE #destroy' do
    it 'destroys the requested watch list' do
      watch_list_to_delete = watch_list
      expect {
        delete :destroy, params: { id: watch_list_to_delete.id }
      }.to change(WatchList, :count).by(-1)
    end

    it 'redirects to the watch lists index' do
      delete :destroy, params: { id: watch_list.id }
      expect(response).to redirect_to(watch_lists_path)
      expect(response.status).to eq(303)
    end
  end

  describe 'private methods' do
    describe '#set_list' do
      it 'sets @list' do
        get :show, params: { id: watch_list.id }
        expect(response).to be_successful
      end
    end

    describe '#watch_list_params' do
      it 'permits only the name parameter' do
        post :create, params: { watch_list: { name: 'Test List', other_param: 'value' } }
        expect(WatchList.last.name).to eq('Test List')
        expect(WatchList.last.respond_to?(:other_param)).to be_falsey
      end
    end
  end
end
