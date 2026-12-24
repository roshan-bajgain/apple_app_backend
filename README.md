

# Online Apple shopping app

> This is the backend project with ruby on rails. I have created API that has image, name, description and price and it return json data.


## Built With

- Ruby on Rails
- Postgres

## Getting Started

To get a local copy up and running follow these simple example steps.

### Prerequisites
- A text editor(preferably Visual Studio Code)


### Using it Locally
- Clone the project from GitHub [here](git@github.com:roshan-bajgain/apple_app_backend.git)
- Run the following commands as listed in your terminal:
- `rails db:create`
- `rails db:migrate`
- `bundle install`
- `rails s` to start the server if rails is setup properly.


## Authors

👤 **Roshan Bajgain**

- GitHub: [@roshan-bajgain](https://github.com/roshan-bajgain)
- Twitter: [@RoshanBajgain10](https://twitter.com/RoshanBajgain10)
- LinkedIn: [LinkedIn](https://www.linkedin.com/in/roshan-bazgain/)

## 🤝 Contributing

Contributions, issues, and feature requests are welcome!

Feel free to check the [issues page](https://github.com/roshan-bajgain/apple_app_backend/issues).

## Show your support

Give a ⭐️ if you like this project!

## Acknowledgments

- Inspiration: College Project

## Hosting the live demo

- `render.yaml` hosts this API on Render's free plan. Open <https://render.com/deploy?repo=https://github.com/roshan-bajgain/apple_app_backend> and fill in `DATABASE_URL` (a Neon connection string), `ADMIN_EMAIL` and `ADMIN_PASSWORD`.
- The first start creates the tables, the starter products and the admin account.
- The free plan wipes uploaded files on every restart. Pictures of the starter products are put back; pictures added later are lost.
- The front end's `vercel.json` forwards API requests to `https://roshan-apple-shop-api.onrender.com`. Update it there if this service gets another address.
