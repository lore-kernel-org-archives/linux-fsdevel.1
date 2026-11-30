Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029051;
	b=yRGpYFi8G7pXUoxPeSwi7vek7Tfkl9b+cqeTbsVIXBrZao6jT3F0sz0OBiO5UV2FtCwt
	 kQ9N8ftXVAMOlqTceoEkClRLKnooEqW8SNKvYHqy8KWMKx2+hcLNPz6JWdh8hlLZAr9hz
	 tTe84d9eMk7ZKyXCD5rxGFMTs+UvhOVOlhzRDFbj5UBKSvZKUJvUcpJGX8udL9VjOL1Lz
	 d6dfi5kdz1lCU5xdMRWR6dZ/RSHD/0l6UPTnBQ44tjY1d8drihVEEux8xGvKdHKLBVQdh
	 tXSG3vywkgzr/ixaC4q4daw5NV5J6c2czS2Mkxwh+i6SkldD9hQgIvRmvyfvpEh9+Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029051;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0BQbSZGMSES8OuRU6CUqhC/MDNoph7VZ9msWJi6UXaM=;
	b=KWxPEA9gXgZJIq+K+Qz2mxU7qwuqiO+78NqcSz6PoRaiWU+WP9oNZH6HaXHX9pJ80lcq
	 jU+jcM2j9zR4lKnzRN/Tc+P3ABPvL7NdFoAEfywAx4mkC7PpoIjn6wHmmxDLkedP/GUWi
	 siYFmKhe6nFkgwlkk2JqwQ6BGRBQ7Tymjuyqd/twtfmaQrMrAVlThFllknV2kfdsc09vk
	 saMcUH8rw9EO309s46riACRqFpNIlbCsqVAKeYhcOWupEcXkdS4gFHDGZ71H8kav8xjZb
	 Tl+tN7x5kantbhmf4BThbJoue9Jj1KEBUUeYryKu6nvkenKzaNUvjf3GiosHgraoU1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IuC0IgYq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5002606A31C;
	Mon, 30 Nov 2026 08:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IuC0IgYq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FADE1F000C1;
	Mon, 30 Nov 2026 08:57:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796029051;
	bh=0BQbSZGMSES8OuRU6CUqhC/MDNoph7VZ9msWJi6UXaM=;
	h=From:Subject:Date:To:Cc;
	b=IuC0IgYqhNlWWXElQXrekEBw9f5Ggy9AwYg7xe1hfo0BKwayU+ahUSLlGOnGOI0Js
	 NCvUsNcdK2086+9jbB+wydqD4YPNVZzwEWkiJI1eOWHUr1kOrzVr6PCfvt4VC4tf6j
	 n/vcdFynXW0Le4bCy2/cIcS1XKNgy1jSTEqk02VTIM00nhF6Pe5TWyu31o1HOKGmNQ
	 K7hR7S7pA9uzB1e/AUIeSIZV7m4qvS6bxcQbs7ih59aGGe65+BF577zWmO7fCQlZKG
	 2dZ0IdU9d19NRbZoaPP5m5Kl76hIK/lFqpsgmVdu9YEI2HrP5HLy8cpcq3WJcAg9AZ
	 R1efupUBmhtog==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH v2 0/6] fat: support O_TMPFILE
Date: Mon, 30 Nov 2026 09:57:05 +0100
Message-Id: <20261130-work-fat-tmpfile-v2-0-99af97d95683@kernel.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Oyw7CIBBFf6VhLQRQ62Plf5gueAwttkIDWDVN/
 12orl2emXtP7owiBAsRnasZBZhstN5l4JsKqU64FrDVmRGnvGaM1/jpQ4+NSDjdR2MHwFRTszv
 Baa+PBuXaGMDY16q8Nl+OD3kDlYqnJKSIgGUQTnXlVIwkG8nPSMq/5Dobkw/vddvEiu/PjIlhi
 rdSiYPkWipOLz0EBwPxoUXNsiwfNXMnfesAAAA=
X-Change-ID: 20261126-work-fat-tmpfile-0d0f49e95d8f
To: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
Cc: linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 Alexander Mikhalitsyn <alex@amutable.com>
X-Mailer: b4 0.17-dev-04696
X-Developer-Signature: v=1; a=openpgp-sha256; l=2405; i=brauner@kernel.org;
 h=from:subject:message-id; bh=GijfaZvHFb+jqoB9lcJhekLq9yULEsnvd/ZASf+9CR8=;
 b=owGbwMvMwCU28Zj0gdSKO4sYT6slMWTzWuXLXtSX77yx6UXryiPGyhqHtTj4zpyb9jLz1u1kW
 beYb/N+dJSyMIhxMciKKbI4tJuEyy3nqdhslKkBM4eVCWQIAxenAEyEbw0jw1dGSY3D8hr5Hh2X
 DO/LdW8Vqu8RFTnRxRWw8V+P+a9VgowMG8Mamd9c0M77qNnQFnRvu+XycxuTdivwfz89J19efaY
 xHwA=
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

This adds O_TMPFILE support to vfat and msdos.

Currently, every O_TMPFILE open on FAT fails with EOPNOTSUPP and
userspace falls back to creating a named temporary file and renaming it
into place. systemd does that in bootctl when it writes to the ESP.

FAT can do O_TMPFILE just fine. It already handles files without a
directory entry: when an open file is unlinked i_pos is reset to 0,
writing the inode does nothing and the clusters are freed when the
inode is evicted. An O_TMPFILE simply starts out in that state.

The only tricky part is linkat(). FAT has no hard links so I added a
->link() that only gives an O_TMPFILE its first name. Everything else
still fails with EPERM. Adding just ->tmpfile() would've been a
regression. systemd only falls back to the named temporary file if the
O_TMPFILE open fails. If the open succeeds it calls linkat() and gives
up if that fails.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Changes in v2:
- Add fat_new_inode() and use it in fat_build_inode() and fat_tmpfile().
- Add msdos_format_new_name() and use it in msdos_create(),
  msdos_mkdir() and msdos_link().
- Add the FIXME comments Hirofumi asked for to vfat_link() and
  msdos_link().
- Add Alexander's Reviewed-by to the patches from v1.
- Link to v1: https://patch.msgid.link/20261126-work-fat-tmpfile-v1-0-3bca7b2dbc20@kernel.org

---
Christian Brauner (6):
      fat: add fat_new_inode()
      fat: add msdos_format_new_name()
      fat: add fat_tmpfile()
      fat: support O_TMPFILE on vfat
      fat: support O_TMPFILE on msdos
      selftests/filesystems: add FAT O_TMPFILE tests

 fs/fat/fat.h                                       |   2 +
 fs/fat/inode.c                                     |  58 +++-
 fs/fat/namei_msdos.c                               | 103 +++++--
 fs/fat/namei_vfat.c                                |  47 +++
 tools/testing/selftests/filesystems/fat/.gitignore |   1 +
 tools/testing/selftests/filesystems/fat/Makefile   |   2 +-
 tools/testing/selftests/filesystems/fat/config     |   1 +
 .../selftests/filesystems/fat/run_fat_tests.sh     |  41 +++
 tools/testing/selftests/filesystems/fat/tmpfile.c  | 324 +++++++++++++++++++++
 9 files changed, 547 insertions(+), 32 deletions(-)
---
base-commit: 2dc60bd9975fc8666a13d58410499e06e6799ba9
change-id: 20261126-work-fat-tmpfile-0d0f49e95d8f

