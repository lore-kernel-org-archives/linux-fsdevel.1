Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449966;
	b=Sy5RN+dFE6b3fHCLMZyg2lCcnjudAvxSY+Q/6CzR3Stmj8v81EF+dLSANZ58kEWUP3TQ
	 Hd7a/7XyhPy0tploQGFNtGi7V9EHPsWN8/HrcuI1Rb8ABFg8sg3I6I3l06y1uibdS8hh0
	 7PzI9/jteICPRy2khlwAr1haZ35K+vEO6qc9xodd9I9R+0AXipFks6hyR73xIJEU2a+4o
	 TUDAeIWF5Y/+FvvzsZJjb9MZOHFkGtWGMrF1My8tu/lbtCklsWxn8jePicyJCuRd1+5VM
	 tFLj5A/RPndF3Ghp7XPnsxvpYrke9+Ia8x8E1sBD0UIdGvpNDvnMq5q8nWP9eGAS0Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449966;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=DjBToqI2VEW3rjRfZx9y5+oeYaHfpWb2blTKtk+pa3g=;
	b=qxCb8iDvIFw6dHN5Qi0fPdlH/4cLY/j/0BRDutABQW2SU4xcaRoxSEltPb+PCmQjJHX4
	 OypiY8k3K4QEqK5Bo01CZ0GpmmO9XmFlDTF152Q9rF2aYqhLs9fiQ/EyHcxVlhcOxj6Yc
	 6LcgvPQTaV26MDUP+XrzxeVBKz2V09F0zu8xpeQWMQV/Y/YLy0QyeNK3JQ22jrSn3jt0s
	 y07X2UffAPyDX7HSdaKs0qOHkh1hY95frsu85bZBoYTQHgpC2y84ovEX8E2TkHVG+vyQ1
	 R/i22Fu7ykOJ8gqt/5WPJG0gJi8BDqZfdREbn/6DJfl7kv3imLHgROiyux+oJLt3y6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oynDcBFf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28ED4606A31D;
	Wed, 16 Dec 2026 19:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oynDcBFf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EC8B1F01562;
	Wed, 16 Dec 2026 19:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797449965;
	bh=DjBToqI2VEW3rjRfZx9y5+oeYaHfpWb2blTKtk+pa3g=;
	h=Date:From:To:Cc:Subject;
	b=oynDcBFf9q3cJcFO2GBQ6MYzBy0Mqy8YonRKL7l3fnnb5B1ZZM3irMVvmHLuOvTno
	 hAEGfa2DDRaYiOT9DZU1OAmSPJTLnvzTelTZ+ZUJOmWEtNiZcc2u33XJB5CKw9a9+a
	 fGuVcs5OjnlDih7SaC4zxr1h/UHCGgvGFHDMq5bWCRxa8lQjEH2ucTPQzsey12uFcJ
	 CAtg8NjgQQYNXH/uHECGwvrQwuYZm+iUNp6JzmVSG6Wztjo/2Pr1BafffQEh8fH+ln
	 njK/T4f3vF59vDY0MYl8Rii+OBMyzqG/HNspvVlgopeOYjsZFq1yqGyruiXd69GUOb
	 M55xHGLuXndyQ==
Date: Wed, 16 Dec 2026 20:39:04 +0100
From: Joel Granados <joel.granados@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Bradley Morgan <brads@mainlining.org>, Kees Cook <kees@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: [GIT PULL] sysctl changes for v7.5-rc1
Message-ID: <ayLo2A7LfrT4CXyM@hobbes>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ozfetqinpyd6q5cv"
Content-Disposition: inline


--ozfetqinpyd6q5cv
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: [GIT PULL] sysctl changes for v7.5-rc1
MIME-Version: 1.0

Linus,

This one is small: the bigger changes to the sysctl core are still under
discussion on the lists. Sending it out a bit early to get ahead of the
holiday season.

Best

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/sysctl/sysctl.git/ tags/sys=
ctl-7.05-rc1

for you to fetch changes up to 3e9aec4cbc82e478e5a841c170abded9d23b2374:

  sysctl: Replace **void with **char in proc_put_{long,char} (2026-12-16 14=
:35:47 +0100)

----------------------------------------------------------------
Summary

* Test ms/jiffies rounding

  Add test_jiffies_conv_{stable_rewrite,roundup_on_write} to
  selftests/sysctl/sysctl.sh. Test that a write of 1 ms does not read back =
a 0,
  and writing back a value that was just read does not change it.

* Misc

  proc_put_long() and proc_put_char() now take a char ** instead of void **.
  The void ** is a leftover from when the buffer was a user pointer, before
  32927393dc1c ("sysctl: pass kernel pointers to ->proc_handler"). No
  functional changes.

* Testing

  This series was tested with sysctl selftests and kunit in x86_64. The tes=
ts
  landed in linux-next around rc4 giving these changes 2 to 3 weeks of test=
ing.

----------------------------------------------------------------
Joel Granados (2):
      sysctl: Test rounding behaviour in jiffy-ms transformation
      sysctl: Replace **void with **char in proc_put_{long,char}

 kernel/sysctl.c                          | 34 ++++++++++------------
 lib/test_sysctl.c                        | 13 ++++++++-
 tools/testing/selftests/sysctl/sysctl.sh | 50 ++++++++++++++++++++++++++++=
++++
 3 files changed, 77 insertions(+), 20 deletions(-)

--=20

Joel Granados

--ozfetqinpyd6q5cv
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQGzBAABCgAdFiEErkcJVyXmMSXOyyeQupfNUreWQU8FAmsi6M4ACgkQupfNUreW
QU/DqgwAi5MOXj56iLaSAuGgRv8BR+yyHLmci5nWj15DDn8AjGCJ3PoVrsVjKnxO
I3+2TcWc5xZ3PaDbI0drs65+HS+FtBIFsnKfbJRPuYnXSTR7ryygV2KEEry2a/k5
nygNyCuWOSg51NH/mbmyzwqRDm39C0lj8aVDkq57Y6Bd10jfroWk4/BmbwA2G2b9
ffp853hl6PHvV2b1NtmFpevctev8Wp/2lfYj0xKezh+F3bHLsMNEIQadauAXHc84
8jTDbGOYHPx1tZjpHv8H/omfESXLDDTE4L7U1RUtGwdXyA2i0c8VCv0lVjM6/gcK
fZ7IuyjX0KqMAe78C2GbkVn5hMieJCAcWhsSgZzg55yz7ZOKNGo+pFQ8EhEYMPGN
aTtRO8l6eZVSTbYYZY7ywis4Gezg1VfqUsC1JIJ15wLSH8Mbi8OkL//j318P5WTD
dl4TwCBD2Az0eXBRwrcnEfWiVeXrEESkmxULtL6//7fZWXG9uV+HabWwx1+m78HT
71cBwE3O
=k/kM
-----END PGP SIGNATURE-----

--ozfetqinpyd6q5cv--
