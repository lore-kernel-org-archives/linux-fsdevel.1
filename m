Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385084;
	b=TFYZ+PququirukiINrwpnOU9+MObaDda4+tS5dOvpuRli5dRxCF+3aLdcPe3XcJcxfh4
	 wrhZ2OWc0ZggMhoG8VT6/iGFJ1pjSUkNYe/Z0KWnkaBvJFKWFiGay9WsApoHtDm4r83B+
	 9lBOD7pn/LyiPQaFeZM485WcO658rrIOBsDLdM9BFQpTVyGfqbdXBbq7cBp/7mHxVBzq4
	 +YGuKvmxpPmBQReR5uEEQXzdIkDhJX1Cq0LWMEe5vW8ZT8XLN95tPnba2rX8uGCqdP5VO
	 +eEBSR8j2+zqBoO0xTM1yC8q7NyQMm3yaVVN1mbIDnzJJCuQdoZCHWPGu+1zeQl0KJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385084;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HesXijt3OQMbspIv2evdiTt5AxfluPATxizM7w6UEKk=;
	b=pe4hkrAktsDXaN6aEgx/KICTvPs0kjHHEAx1cMWCSH/Hg+ZU/lgMq8Z1XuBg4wKDacYv
	 j7pos3MeUMorufrP3n25EY1mr/n+XgGgGNq860ECfQ41qWUF1Lxm6R91yRkmeNxMdDtNf
	 eSZyJvBkVxnUR3YMwrZBwzVXgL9PupWzPS2aC0tfsg3dIJ2q/aLtnKMGVX0IU6K9Z06H3
	 +ftQW6sKfUqURZKGirNtX0VuIFZvPqOUY4wfyMJEUP2+W3YjjoRs9ObOY4kM5+l8Jg5BH
	 iPM1geOQnvrHAxpGwhnnNgxH4d51LQuc125HPxBp019HPFJcLBVgZ7qnDJhAq6TscGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+vb8nC+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB1C0606A324;
	Wed, 16 Dec 2026 01:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+vb8nC+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A816F1F01572;
	Wed, 16 Dec 2026 01:37:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385084;
	bh=HesXijt3OQMbspIv2evdiTt5AxfluPATxizM7w6UEKk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a+vb8nC+aJvQ4kyHGkUkgtiGbOl6j09CgaXexiZeSmOXafUPTpekwCbZsDBAWrvUR
	 Stnq7ntXA/dx9x9ohazQ5BjUFHPoiiBWlnsJmrJzyVJp54/+hjI60c3gyB6fW+NVl9
	 G3sSxOBjbqSSgetscXfNlaKcBe3G6MMygJLsQvYv3c3Q1sfbXZ+eWELXJUE+b0Ox2e
	 jAskOvkKUqdPnVlN4e1fgBlG1YGvBemp28NhoweEstdR3qSswwsZN6rppXuE//ASem
	 RCu6WY1y1kut1xZMLyzPaJ4RkPDANv+o/bIfrSS6QNQZqUlKXYf33TmucjPtFqPKrw
	 dAHmvaYUNcB+A==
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
Subject: [PATCH 07/10] rust: miscdevice: add MiscDeviceOptions::new()
Date: Wed, 16 Dec 2026 02:37:05 +0100
Message-ID: <20261216013713.2909410-8-dakr@kernel.org>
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

Add a constructor and make the name field private so that we can extend
MiscDeviceOptions without having to update existing drivers.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 rust/kernel/miscdevice.rs        | 7 ++++++-
 samples/rust/rust_misc_device.rs | 4 +---
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/rust/kernel/miscdevice.rs b/rust/kernel/miscdevice.rs
index b435f2ba1367..b4ac0724e87b 100644
--- a/rust/kernel/miscdevice.rs
+++ b/rust/kernel/miscdevice.rs
@@ -38,10 +38,15 @@
 #[derive(Copy, Clone)]
 pub struct MiscDeviceOptions {
     /// The name of the miscdevice.
-    pub name: &'static CStr,
+    name: &'static CStr,
 }
 
 impl MiscDeviceOptions {
+    /// Create options for a misc device with the given name.
+    pub const fn new(name: &'static CStr) -> Self {
+        Self { name }
+    }
+
     /// Create a raw `struct miscdev` ready for registration.
     pub const fn into_raw<T: MiscDevice>(self) -> bindings::miscdevice {
         let mut result: bindings::miscdevice = pin_init::zeroed();
diff --git a/samples/rust/rust_misc_device.rs b/samples/rust/rust_misc_device.rs
index 4e802f2a8a72..f77fe27252b3 100644
--- a/samples/rust/rust_misc_device.rs
+++ b/samples/rust/rust_misc_device.rs
@@ -151,9 +151,7 @@ impl kernel::InPlaceModule for RustMiscDeviceModule {
     fn init(_module: &'static ThisModule) -> impl PinInit<Self, Error> {
         pr_info!("Initialising Rust Misc Device Sample\n");
 
-        let options = MiscDeviceOptions {
-            name: c"rust-misc-device",
-        };
+        let options = MiscDeviceOptions::new(c"rust-misc-device");
 
         try_pin_init!(Self {
             // SAFETY: `_miscdev` is stored in `RustMiscDeviceModule` and dropped when the module
-- 
2.56.1

