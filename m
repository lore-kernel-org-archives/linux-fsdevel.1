Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385095;
	b=NqU+6u4FGaaNcLbz/3r+ndtLwQc3hmj0/qGJeTqzg8sXDOrtZRudFbjlILlg0b1NWzYx
	 0ALZMIZ0g8utYRxZdJRZZGWNc3LpVnNAxLFSvzp3BxksNAg4lgapI78Z9gJFjbT9mT2Mb
	 YW5xh9Jlctkiwyni3vnZ4QrABEHwCXNNGs8tSqd7o+sGpajtRxIixtJTvPK/JRiyQCbW3
	 AMGcTTbWwIXbxu74O3MomjZzQ7Jg0v/b+CUWzH1HXuV4+eYRB+cG5ch3IWxQ20LhU8wZU
	 R5kPDliUbIDf7/q9uJtyxrO0lAUPu9/mJ/Wp3+JCR0uvSkDC8fxPS/862z4q12YEs1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385095;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bSyH/VPEle+dkgC6lN/j5fdrufhfzCBFlD94u0fDV3s=;
	b=JDd1yHTYmagd5SGTxMsj8dhNMsBMCd05cB2NxCz4RnOiBlg0EVkkPQs+8YG7GDaWdXK1
	 AfCDX/lrHi+2XkynrIICk4weQHZi6bL204ZOT/aFrLgCVJg+ndj2TOVjR9+oofmYkX3Hb
	 rt5gmopwotXkxEVvPpoe88UBi4ka5uaR8GMoLKa0hcQrzLMRjAjLRX4exVcs2AY1l8oea
	 SEU1yQpF5MbqndCKwGF7m2BOn+SrDUFPrTD+T01ZLdCGwrLmWPY/wa2WHl24ADAJN2VhW
	 yxCCTr/uVdezC4ibE3UFwD9dhEc8icqseZ0IbqYSerxjiM7NloaVLb6MHQ0KjP1EY5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmpxNrgK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDD2606A327;
	Wed, 16 Dec 2026 01:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmpxNrgK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FDE71F01562;
	Wed, 16 Dec 2026 01:38:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385095;
	bh=bSyH/VPEle+dkgC6lN/j5fdrufhfzCBFlD94u0fDV3s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EmpxNrgKaGPs4BEssJaA/K5HrNfo9gIJUEhf8AaB1hZi2VymGickVmlrBBVxclYQH
	 tN3h9Ksj6NhyI5xPVF5PJWxW7/G4MKad3Ticv90nARmEKpl9Ot94q2/s2j4zRGDcCn
	 U5/aEMw+4rTd2APaiajV0Y0mk2CTnUwtUBhL1sXOELhckt4OaL7j5WkSlxIL26WOaT
	 fJhbJdA65CbYOh9UrvIIEi/jVXUVA3ou+dezKyD9GQCt9GEt6W5rgPdUPUN1DlYp8E
	 ZR2t9VhOyT2leOtxDODyOfG8ESb6IKHkw0x2TgTvKJHCPKMMqZ5G27sEGDnwyJ8F4u
	 N+frwUTGuvl4A==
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
Subject: [PATCH 09/10] rust: miscdevice: rename MiscDeviceRegistration::register() to new()
Date: Wed, 16 Dec 2026 02:37:07 +0100
Message-ID: <20261216013713.2909410-10-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216013713.2909410-1-dakr@kernel.org>
References: <20261216013713.2909410-1-dakr@kernel.org>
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

Use new() for consistency with other registration types, such as
drm::Registration and fwctl::Registration.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 rust/kernel/miscdevice.rs        | 2 +-
 samples/rust/rust_misc_device.rs | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/rust/kernel/miscdevice.rs b/rust/kernel/miscdevice.rs
index 9020de2d37a4..31428fbf2075 100644
--- a/rust/kernel/miscdevice.rs
+++ b/rust/kernel/miscdevice.rs
@@ -113,7 +113,7 @@ impl<'a, T: MiscDevice> MiscDeviceRegistration<'a, T> {
     ///
     /// The caller must not `mem::forget()` the returned [`MiscDeviceRegistration`] or otherwise
     /// prevent its [`Drop`] implementation from running.
-    pub unsafe fn register(
+    pub unsafe fn new(
         opts: MiscDeviceOptions<'a>,
         data: impl PinInit<T, Error>,
     ) -> impl PinInit<Self, Error> {
diff --git a/samples/rust/rust_misc_device.rs b/samples/rust/rust_misc_device.rs
index 2a999892bd20..5961da464925 100644
--- a/samples/rust/rust_misc_device.rs
+++ b/samples/rust/rust_misc_device.rs
@@ -157,7 +157,7 @@ fn init(_module: &'static ThisModule) -> impl PinInit<Self, Error> {
             // SAFETY: `_miscdev` is stored in `RustMiscDeviceModule` and dropped when the module
             // is unloaded; `mem::forget()` is never called on it.
             _miscdev <- unsafe {
-                MiscDeviceRegistration::register(options, try_pin_init!(RustMiscDevice {}))
+                MiscDeviceRegistration::new(options, try_pin_init!(RustMiscDevice {}))
             },
         })
     }
-- 
2.56.1

