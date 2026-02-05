# Run the app in debug mode on port 8000
run:
	cd tutorial; flask --app flaskr init-db
	cd tutorial; flask --app flaskr run --debug --port 8000
	#flask --app flaskr:create_app run --debug

# Register several users with the app
users:

	curl -X POST http://127.0.0.1:8000/auth/register \
		-H "Content-Type: application/x-www-form-urlencoded" \
		-d "username=anthony" \
		-d "password=anthonypass"
	curl -X POST http://127.0.0.1:8000/auth/register \
		-H "Content-Type: application/x-www-form-urlencoded" \
		-d "username=jovienne" \
		-d "password=joviennepass"
	curl -X POST http://127.0.0.1:8000/auth/register \
		-H "Content-Type: application/x-www-form-urlencoded" \
		-d "username=bronson" \
		-d "password=bronsonpass"

# Get a copy of the tutorial from the flask repo on github.com using SSH
setup:
	git clone git@github.com:pallets/flask.git
	cp -r flask/examples/tutorial .
	rm -rf flask  # delete the flask repo that we just cloned
