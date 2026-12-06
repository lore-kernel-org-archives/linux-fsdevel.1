Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576995;
	b=QR19AmR0CbJpDLlDN5UrLfQyt005ejgHac83GvTqg0kKnEAnya9x+DmhAajF/a8YtN4i
	 S4yWWUX0ogU2wn4XRBV4g3wSfIT4DCr0cA4Ujz5gFMhKEAHCm0e5Uh9dkHqntCc+CftZl
	 46AZMxlLF8V6j7ps4lE33I8pbD7VF49mepf3tVz1aT/YIl6sNANSnxy6S1Py5aMdsrngb
	 XscAYQvS9S+w4sDu7JAObxwC4Vk6habriZVMNQ286Z2TQPq+zq5uXsrGxVFPKfoW0aaM7
	 6yQZnLuKJCgHWHJhkOzKFX4sDUtOmvRn/logRgVU4eqhhrv7JyuRUbkvCzNHGY7L1Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576995;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=TOtz0Gm/2PH08dTLNOx4n7oJAr21TRg8hB8SpPsKXNg=;
	b=nmEvSBjiJKz4+YFrlGCpPtrsaBSjmJYFUIrc7kazCfx85wRSaxF/K43ihp2uOKsxq1mg
	 C7EerV+TZfto/WQcxwGAFOpo1epwoaPyrvw7jus9xeOVc5E9r1R8fFY7OHc05DY/ENAXS
	 BE1EpgVQgqlvjjJoYJoj8vMt8lyeI9Os/cT9p7btxru1OoUnbghUUQIrCfukEpnyfFBSf
	 HivCRdgp+mibLJOsEE0nfx5z9hy3JIwuIESr0toxsz0WHnKKihQRm8XmwaJPKFC40w2dZ
	 uZKgUhVlQNvXgCWfp3r52XhsCO5N/AkxmGOUV2mNDnOQqGrHQeaEShHmEHECzT94kEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=agHICnbI;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92CBB606A32F;
	Sun,  6 Dec 2026 17:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92CBB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=agHICnbI
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jjBYN6ZRgzMldw;
	Sun, 06 Dec 2026 18:09:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796576984;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TOtz0Gm/2PH08dTLNOx4n7oJAr21TRg8hB8SpPsKXNg=;
	b=agHICnbILmj1svpHYOt1nTtPt+YlZ/0ycbv2nY64U5qdSBhwSRwCFxEz/TqMGexqRI2f00
	p7xl4WJRK1N+YCGTAZ1zL6T5Zq/C4YVaj06Ubcu7/WA3hbKqYX03oqx+QeIUhP8IA6OHTZ
	dbmlKx77QH/lV2je9BGi19sMjqqP12Ug/YCIcIQcsdGIRruwmRASL0y9ws7jmGdOfGKNBF
	NzaqC5BI6G2t7X7N8ZLnxNgXksmszX2Uk7TtEiaGFbRCq1ZP6gvlhT2QEJwG/h6pIfzE7z
	GKPgwfAo7zMpu1M7gj8LnsWeERVEAOokofhHxV5MlQtNfE+1SI9PUJbEj9nAJg==
From: Maurice Hieronymus <mhi@mailbox.org>
Date: Sun, 06 Dec 2026 18:09:30 +0100
Subject: [PATCH v2 4/4] rust: fs: kiocb: return file::Offset from ki_pos()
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
Message-Id: <20261206-file-offset-v2-4-dc74a8351f3d@mailbox.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796576970; l=984;
 i=mhi@mailbox.org; s=20260525; h=from:subject:message-id;
 bh=LjtLG2ze10C097cI4SztUvULdo9tuvT4hWna8gHvRqA=;
 b=p5JnuJZKlh/R6P3EZZXwRp/0hs5fmiFNsWyXvZs5cfwA6m/ccaQOkePJ0dcLNIR2bWY+E5utT
 QAHeLmaeMlUA9UxkzSd6BIwnaonyo1R1foO3CbQfACD3ZzFz72FN9ne
X-Developer-Key: i=mhi@mailbox.org; a=ed25519;
 pk=AHlEkGG3hpXZHntlEzF42Ip/LFyXWOgsNUvaHqAnV80=
X-MBO-RS-META: ufznyqsp9qxxfr9k5sqj9cgw8h1itxj8
X-MBO-RS-ID: 29693b57a89426550e6

`ki_pos_mut()` already returns `file::Offset`, but `ki_pos()` still
returns a raw `i64`. Make it return `file::Offset` as well so both
accessors agree on the type.

Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>
---
 rust/kernel/fs/kiocb.rs | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/rust/kernel/fs/kiocb.rs b/rust/kernel/fs/kiocb.rs
index 3159b9ac2bf6..976b5ef4b76f 100644
--- a/rust/kernel/fs/kiocb.rs
+++ b/rust/kernel/fs/kiocb.rs
@@ -58,9 +58,9 @@ pub fn file(&self) -> <T as ForeignOwnable>::Borrowed<'a> {
     }
 
     /// Gets the current value of `ki_pos`.
-    pub fn ki_pos(&self) -> i64 {
+    pub fn ki_pos(&self) -> file::Offset {
         // SAFETY: We have shared access to the kiocb, so we can read its `ki_pos` field.
-        unsafe { (*self.as_raw()).ki_pos }
+        file::Offset::from(unsafe { (*self.as_raw()).ki_pos })
     }
 
     /// Gets a mutable reference to the `ki_pos` field.

-- 
2.54.0

