Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576992;
	b=cAsANCtWLDYj7XNBGfH9CuAmkmOSWzxAKg45Q1T9vnrXmH6geFT5CZzYeIVV/S1KWV3J
	 TZR6a4IO6R3OUU+FgxEfct24FaX+oQlUDSTI5HCBTJFSxSnbDk4pqujWe0Ab+1/ZYJnFS
	 4Rx57/PqseoG9FOtOUe9RvJ1BxRD/MDXhGef514ZDBF6wnavQkzpniIqOhsl64974FwdG
	 7CTxf5BghyhbFZ9vH687TkZ9z8To8MZ0SobvpiXo7lJJjz6lGBNp01hNBhGAggEFXzOtP
	 DyzBGmsPts+7LbSH4gAvosZmf9owQG0bmTtynIDmdwk293Rc0ZvovcefoLDHW+n/Kdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576992;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=yVUWf33omnkC1/qX3s3z5jROADKu3HZhsYUB6+MOPmc=;
	b=OXxwH98AJ5vDsALheUlxtjxlHoh4e4hbCkO6ZV71fvPjURqKNFmWjYKGbLjJ0ZHu4qwK
	 LxEN7cWACgHM3R9l460oFRJyT8JE4suX5k5u5v0zb8ZbK5LiG6ezdONdcJvSAKXWnQm+n
	 FfvdjmAVm3lv3/Gs127RCpGcfv9zTszfdXJA+IeC4WdzIRrQcist86yCj8+NKD6o8vaTq
	 zHEy+NYHeumfxYZ17PGHY/4MwaKiXIJnws0tjBpHoxSBBzBV8FRjK/zJMu4SQ83YnXVXh
	 f9QWJVmBw4NDJGTM7MhfwmtcD29X6aqs3zv4jH3zItVJ2Uzwi0VBSrPNLjhAIQKL7rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Tk2lZhXd;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB07F606A321;
	Sun,  6 Dec 2026 17:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB07F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Tk2lZhXd
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jjBYL206nzMlf8;
	Sun, 06 Dec 2026 18:09:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796576982;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yVUWf33omnkC1/qX3s3z5jROADKu3HZhsYUB6+MOPmc=;
	b=Tk2lZhXd1zcIq/2hH1qGcHUR5mvH0WuJQGs9eVgUdUueAeUYFf7S2Mrt9IaGa9AHc7bb08
	NXmdTjsnHxCSwq9MuyOB3Y2u/up0X7ttb58SKgArSgwri5VJHjbKcIbuUJ4pVHiWeOumj1
	nCuA4ZXBJWB8IXpKLCxVduq7cpF0zNv96WgoFuY7o4rh+WgyWzDzJcQJ3lwB5QYtwFoP+6
	t/LFMoH89qsKZdArYB5A8syyEi/xewIC0jsDmqTj04VYAEJpxE6rKyv8sJA14SaBFnMpuX
	4//K7cSiAISoI6G/8AZopFLNZAnhTK47N2Jv8E72ErVTTVMsmtwLWORuTcEPdw==
From: Maurice Hieronymus <mhi@mailbox.org>
Date: Sun, 06 Dec 2026 18:09:29 +0100
Subject: [PATCH v2 3/4] rust: iov: take advantage from file::Offset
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
Message-Id: <20261206-file-offset-v2-3-dc74a8351f3d@mailbox.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796576970; l=2537;
 i=mhi@mailbox.org; s=20260525; h=from:subject:message-id;
 bh=ftC9a6EPDFU6ISweOJ9zSam1jJGsjKaOw/c+hRn0mJU=;
 b=jtzSqkY4qNNET2uXGq5vFWB6YVcg9qkPsCzmV8yJOaebVoi+s0l+8mOZFNDPJh9ezSmqQdKlS
 Q/t6cc469IfDFbRvnjsA+OaFUb6hiT83wPbxtySb5bbmIz2C8IDePjB
X-Developer-Key: i=mhi@mailbox.org; a=ed25519;
 pk=AHlEkGG3hpXZHntlEzF42Ip/LFyXWOgsNUvaHqAnV80=
X-MBO-RS-META: nsk8rgyeztjubm4ofua8wwpf9qhyztnu
X-MBO-RS-ID: 8db37ef17d40db2fb3f

From: Danilo Krummrich <dakr@kernel.org>

Make use of file::Offset, now that we have a dedicated type for it.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>
---
 rust/kernel/iov.rs               | 13 +++++++++----
 samples/rust/rust_misc_device.rs |  2 +-
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/rust/kernel/iov.rs b/rust/kernel/iov.rs
index 8caf04518047..9dbe07aca9eb 100644
--- a/rust/kernel/iov.rs
+++ b/rust/kernel/iov.rs
@@ -10,6 +10,7 @@
 use crate::{
     alloc::{Allocator, Flags},
     bindings,
+    fs::file,
     prelude::*,
     types::Opaque,
 };
@@ -292,8 +293,12 @@ pub fn copy_to_iter(&mut self, input: &[u8]) -> usize {
     /// that the file will appear to contain `contents` even if takes multiple reads to read the
     /// entire file.
     #[inline]
-    pub fn simple_read_from_buffer(&mut self, ppos: &mut i64, contents: &[u8]) -> Result<usize> {
-        if *ppos < 0 {
+    pub fn simple_read_from_buffer(
+        &mut self,
+        ppos: &mut file::Offset,
+        contents: &[u8],
+    ) -> Result<usize> {
+        if ppos.is_negative() {
             return Err(EINVAL);
         }
         let Ok(pos) = usize::try_from(*ppos) else {
@@ -306,8 +311,8 @@ pub fn simple_read_from_buffer(&mut self, ppos: &mut i64, contents: &[u8]) -> Re
         // BOUNDS: We just checked that `pos < contents.len()` above.
         let num_written = self.copy_to_iter(&contents[pos..]);
 
-        // OVERFLOW: `pos+num_written <= contents.len() <= isize::MAX <= i64::MAX`.
-        *ppos = (pos + num_written) as i64;
+        // OVERFLOW: `pos+num_written <= contents.len() <= isize::MAX <= file::Offset::MAX`.
+        *ppos += num_written as isize;
 
         Ok(num_written)
     }
diff --git a/samples/rust/rust_misc_device.rs b/samples/rust/rust_misc_device.rs
index d34fade9deb9..b73d94665c2b 100644
--- a/samples/rust/rust_misc_device.rs
+++ b/samples/rust/rust_misc_device.rs
@@ -212,7 +212,7 @@ fn read_iter(mut kiocb: Kiocb<'_, Self::File>, iov: &mut IovIterDest<'_>) -> Res
 
         let inner = me.inner.lock();
         // Read the buffer contents, taking the file position into account.
-        let read = iov.simple_read_from_buffer(&mut kiocb.ki_pos_mut().0, &inner.buffer)?;
+        let read = iov.simple_read_from_buffer(kiocb.ki_pos_mut(), &inner.buffer)?;
 
         Ok(read)
     }

-- 
2.54.0

