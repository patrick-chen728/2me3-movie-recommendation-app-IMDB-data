# Usage
Download the data from the [IMDB](https://developer.imdb.com/non-commercial-datasets/).
The following datasets are needed:

- `title.basics.tsv.gz`
- `title.crew.tsv.gz`
- `title.ratings.tsv.gz`
- `name.basics.tsv.gz`

Once they are unzipped, run `./convert_all.sh` to convert tab separated values
to comma separated values. Then run `./format_csv.sh` to generate a output csv.

# Dependencies
- `sed`
- `csvsql` from `csvkit`

# Output
The output is in `output.csv`. A pre-computed output is included in the repo for
convenience.
