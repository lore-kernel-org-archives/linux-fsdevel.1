Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385043;
	b=xKgVtAnD9T7eDzOOt6UgNBIq5F/pPw8DRJ8REzWL7VvPfe7hWYKgS1D1DwjvyI3kasz4
	 Hov+/V/KyMPzxwbZXChMNB9pKSP0E2yTBUiWBbCZulugLR8an1HJh2AjuvluzlKa9o7em
	 aldRvEI3+ozUFat5png2QUQvNvEqjKxuBq5llxqmLNsV6LboQLHpUllNXsMjrybNlEd2j
	 i9uBRjLn2mxn2qJY4zN57L78IjrflBzmlkdwa2b7VP+jTQwy5dy0mRla58xhQc0hfPVYn
	 p1XamQQtSqAeRBcceum3KpjbQaTv7KZl9L4FVcA6rkp1SCsihz3Y+O0Jy1FirVGN/MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385043;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xzS9T+OGx1uh0nP9Paly3Thd2cpFVbe2drTY+7wtVI4=;
	b=GPOyrNKlqlkWsxDwHiR1y2JtDmvIKB/l3D5uf+ud2Xjz8SeA7dUvRT5dJceVcGGY03Ek
	 xhC9OIiKcSfC9d/l34viD2dCgXZcvcustlu41VxNcxK2+0RvV5nblFp4bfH4UghiaqEnT
	 S7wEZlWkLqXifuHR4iDnALmfjJOUhyQ+Mvq5bUToDJDXylKYHJ/TzXfWsd2G85b7VrzRB
	 x0l4bcFZ5ZIHZlbwEdOOVYyUu8HE3RDS7FY2iEgHdC9nQFWfnLAbWU0hlVXhBX8Hut3jO
	 cRSmZ9aoj/SD+uIy5gJQrge1OQFwDf6IXuwORVgSkEsqBnDAQ2o/Ys7G6/UZgU097mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgih8Sqr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C34A606A31D;
	Wed, 16 Dec 2026 01:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgih8Sqr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CFE91F00936;
	Wed, 16 Dec 2026 01:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385043;
	bh=xzS9T+OGx1uh0nP9Paly3Thd2cpFVbe2drTY+7wtVI4=;
	h=From:To:Cc:Subject:Date;
	b=kgih8SqrFhfJtoB4NsL1ZPUUyaG25sF3lf2lKjuFsaIAWIQfbYyUEHAWp4dFzxO7b
	 OZlBGWhB2E3esUzDV0cxOnEIRn9cetCNIlC0wwM5p0yy3qNytsfT1OTPLDduSHxzkk
	 yW/j0nKae8AkFk6ytF1S1KxqmGSbacBcSBxN5XQNf6M9E3S5V+0lLcYle3zXBCXR+1
	 OKdOBFbFo+r9uvzDr/A8otRsidausWz+By2YjWFQS4bTE4l64c5V8XK+OoUvzyk83a
	 A17ZUPIQ8ZyCIhb+fOuOoyr6b3hDj9BTPk4AxJCpuLoQyI4LlqlQ6Qr2jPqxLZnmxt
	 LCp128y1MLgeA==
From: Danilo Krummrich <dakr@kernel.org>
To: arnd@arndb.de,
	gregkh@linuxfoundation.org,
	aliceryhl@google.com,
	ojeda@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	tmgross@umich.edu,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz
Cc: linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 00/10] rust: miscdevice: add support for parent devices
Date: Wed, 16 Dec 2026 02:36:58 +0100
Message-ID: <20261216013713.2909410-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This patch series extends the Rust miscdevice abstraction to support
parent (bus) devices.

Currently, drivers can still receive file operations callbacks after
misc_deregister() has returned. Hence, the file private data cannot
borrow from the registration.

Use struct misc_ops to synchronize file operations, including ->close(),
with misc_deregister().

Tie the lifetime of the registration to the driver's binding to the
parent device. This allows drivers to store device resources in both
the registration data and the file private data.

This will be used in nova-core to register a misc device per GPU and
expose interfaces required even without nova-drm, e.g. for nova-vgpu.

This series depends on [1].

[1] https://lore.kernel.org/lkml/20261216012953.2904373-1-dakr@kernel.org/

Danilo Krummrich (10):
  char: misc: add {read,write}_iter, mmap, show_fdinfo to misc_ops
  rust: fs: decouple Kiocb from file data storage
  rust: fs: make Kiocb invariant over T
  rust: miscdevice: convert to struct misc_ops
  rust: miscdevice: pass the registration to all callbacks
  rust: miscdevice: allow file data to borrow from the registration
  rust: miscdevice: add MiscDeviceOptions::new()
  rust: miscdevice: allow drivers to specify a parent device
  rust: miscdevice: rename MiscDeviceRegistration::register() to new()
  char: misc: allow drivers to specify an instance ID

 Documentation/driver-api/misc_devices.rst |   2 +-
 MAINTAINERS                               |   1 +
 drivers/char/misc.c                       |  65 +++-
 include/linux/miscdevice.h                |  50 ++-
 rust/helpers/helpers.c                    |   1 +
 rust/helpers/miscdevice.c                 |   8 +
 rust/kernel/fs/kiocb.rs                   |  52 ++-
 rust/kernel/miscdevice.rs                 | 430 ++++++++++++++--------
 samples/rust/rust_misc_device.rs          |  44 ++-
 9 files changed, 456 insertions(+), 197 deletions(-)
 create mode 100644 rust/helpers/miscdevice.c


base-commit: 5d06c4fafb59def5ebb3bea6fb90d19a1840c9ca
prerequisite-patch-id: d84325fe6f00b895449e910202c3fc70fe081d5e
prerequisite-patch-id: 0a55357debbcbd1406e6d1e933ed0ca8e816f761
prerequisite-patch-id: 0fb054a6cd77c093dd0427c18f6eb87b29363378
prerequisite-patch-id: 2793041a1fa2bfbbd714be5eba42d73d7f1f596f
prerequisite-patch-id: 7b00c006927b3bea924bba0d1e928e00d0177ffa
prerequisite-patch-id: 8cc235a18a8bda69eb7044cb9756a3fc22d8022d
prerequisite-patch-id: d9804f411de401118a976df48b9474030e82fb87
prerequisite-patch-id: 00ee2ef34cea124b561013a63385831381a8234d
prerequisite-patch-id: c6893a88f2297c7f77900323f0f7333ac59784f3
prerequisite-patch-id: ca059d8f435d0723eef38daf9ac3ef2d0867466e
-- 
2.56.1

