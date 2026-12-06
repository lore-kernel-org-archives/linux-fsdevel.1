Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576989;
	b=n12iQoFRqBBn0AChZJ/5BL8kumLLHkmIdqOnsG9cEO0XZ3pdTvms9LuM47S8+cNANdAU
	 YgZx+LfknNOJ3LJA/nrGz9OK6hgWKt6A2h/1Cv14x6e042zkJ4MrdwFnOGmaRjJCh3QaT
	 rjP94YAjmwXT417lzacEVP8fyu3Tv1u0Ab57+VkTehkSDas2Cglfpc1GzxKQrsGQ7ybjT
	 npWYA526pOiYmLYAu2WqB+4VH8kLvfODRoVA5fiZJIxGFeWkH6FQb2mgzYFlW+EZ6Giob
	 KsPjxqZcf9YrSwmAbJjifhX2xSP1L4HdFHta6VGjyzYqhD/wI2LbtnTSO8kbU1oqn0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576989;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=LxUmahz6GY8BsU8+OaHsZqGuANsNgMC2N31UpRSHuz4=;
	b=VhUZT5oth42eViuCQq6wv722L+vB5zKAOZo+cJQmO2vOascrs0xIEaNfXUVzJ5Ls91gM
	 pqvTC4+lTNh/e2pje2CizXsUN8X/Gjkfddzxor8p14J4EkfnucNT3OS779VcbVUkPGau5
	 GjPuIlLo7KZK0IzmMSxxI5SinzUX7sIgRz6MsFb/B8KWGZJNcdddzkDBOpkOcaJGyxyKy
	 6Ai+tB2nKbxtXlRil62HJone/15qE/fEa1ZWxLtXaByGRs42CNh4L5PmtBOsgWWw2ysOo
	 kA3RkspxCxk/e96/CtpdXWnjhxqdod5WgU8+uzJf7pNzxwg04hsBZ/FYOIiZcXNc5HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=mDGyOyxe;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8367D606A322;
	Sun,  6 Dec 2026 17:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8367D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=mDGyOyxe
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jjBYH4lTfzKmct;
	Sun, 06 Dec 2026 18:09:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796576979;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LxUmahz6GY8BsU8+OaHsZqGuANsNgMC2N31UpRSHuz4=;
	b=mDGyOyxeV0AH5cHeBYELd7ozaGRNFJcS3SSV0q30kM+4v77MlG2Bq7guuWf2H1UhlgyFdQ
	LsqIH9WXxQlFpiaRYEhdKk3sKAeOAs3Y8gCWMJsYR3qTcd+kZAH3gEKxoGdSac4744z2BI
	l4wojIzY0UycZAqRbSuSqjovf8QDGVxgIjxyhqhTJ1Jkyi46sVlMqcVqRy22BXG8FANFKF
	jVRvCXmUMdPR1cxMlMJJ4LtbXA0GjL0SauY08huzYwdg1xreYudtX3kZnE0PK9Imlp5hmF
	RmHHCChZzTGEVzav7yRBryEXIzJgxpju5536pobdsVJPp7IkBdfO6xnv8cHd3w==
From: Maurice Hieronymus <mhi@mailbox.org>
Date: Sun, 06 Dec 2026 18:09:28 +0100
Subject: [PATCH v2 2/4] rust: fs: kiocb: take advantage from file::Offset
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
Message-Id: <20261206-file-offset-v2-2-dc74a8351f3d@mailbox.org>
References: <20261206-file-offset-v2-0-dc74a8351f3d@mailbox.org>
In-Reply-To: <20261206-file-offset-v2-0-dc74a8351f3d@mailbox.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Abdiel Janulgue <abdiel.janulgue@gmail.com>, 
 Robin Murphy <robin.murphy@arm.com>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
 Arnd Bergmann <arnd@arndb.de>
Cc: driver-core@lists.linux.dev, rust-for-linux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, Maurice Hieronymus <mhi@mailbox.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796576970; l=2454;
 i=mhi@mailbox.org; s=20260525; h=from:subject:message-id;
 bh=9pROaEmxa+5O0cNviJbgoFuehkMZ9hhE0jRUUENL38c=;
 b=vf1X+95p85if8pzWgeg3McQ+3tRmYY3bMc3tMIkZexZveBUWTSSrNog0Er1X7BPHQ1Fb5FlFG
 buCrHMB3IcLBSHkgAyhwrEZP6wO9+avI8IOKV4Xp0MroTWGWUdRtOEI
X-Developer-Key: i=mhi@mailbox.org; a=ed25519;
 pk=AHlEkGG3hpXZHntlEzF42Ip/LFyXWOgsNUvaHqAnV80=
X-MBO-RS-META: jpcpgzpe8ayfufg9qc5851neqzfyg4ba
X-MBO-RS-ID: 187fa94db929c923f0d

From: Danilo Krummrich <dakr@kernel.org>

Make use of file::Offset, now that we have a dedicated type for it.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>
---
 rust/kernel/fs/kiocb.rs          | 9 ++++++---
 samples/rust/rust_misc_device.rs | 5 +++--
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/rust/kernel/fs/kiocb.rs b/rust/kernel/fs/kiocb.rs
index 84c936cd69b0..3159b9ac2bf6 100644
--- a/rust/kernel/fs/kiocb.rs
+++ b/rust/kernel/fs/kiocb.rs
@@ -8,7 +8,10 @@
 
 use core::marker::PhantomData;
 use core::ptr::NonNull;
-use kernel::types::ForeignOwnable;
+use kernel::{
+    fs::file,
+    types::ForeignOwnable, //
+};
 
 /// Wrapper for the kernel's `struct kiocb`.
 ///
@@ -61,8 +64,8 @@ pub fn ki_pos(&self) -> i64 {
     }
 
     /// Gets a mutable reference to the `ki_pos` field.
-    pub fn ki_pos_mut(&mut self) -> &mut i64 {
+    pub fn ki_pos_mut(&mut self) -> &mut file::Offset {
         // SAFETY: We have exclusive access to the kiocb, so we can write to `ki_pos`.
-        unsafe { &mut (*self.as_raw()).ki_pos }
+        unsafe { file::Offset::from_raw(&raw mut (*self.as_raw()).ki_pos) }
     }
 }
diff --git a/samples/rust/rust_misc_device.rs b/samples/rust/rust_misc_device.rs
index f5b2b00b933a..d34fade9deb9 100644
--- a/samples/rust/rust_misc_device.rs
+++ b/samples/rust/rust_misc_device.rs
@@ -98,6 +98,7 @@
 use kernel::{
     device::Device,
     fs::{
+        file,
         File,
         Kiocb, //
     },
@@ -211,7 +212,7 @@ fn read_iter(mut kiocb: Kiocb<'_, Self::File>, iov: &mut IovIterDest<'_>) -> Res
 
         let inner = me.inner.lock();
         // Read the buffer contents, taking the file position into account.
-        let read = iov.simple_read_from_buffer(kiocb.ki_pos_mut(), &inner.buffer)?;
+        let read = iov.simple_read_from_buffer(&mut kiocb.ki_pos_mut().0, &inner.buffer)?;
 
         Ok(read)
     }
@@ -227,7 +228,7 @@ fn write_iter(mut kiocb: Kiocb<'_, Self::File>, iov: &mut IovIterSource<'_>) ->
         let len = iov.copy_from_iter_vec(&mut inner.buffer, GFP_KERNEL)?;
 
         // Set position to zero so that future `read` calls will see the new contents.
-        *kiocb.ki_pos_mut() = 0;
+        *kiocb.ki_pos_mut() = file::Offset::from(0);
 
         Ok(len)
     }

-- 
2.54.0

