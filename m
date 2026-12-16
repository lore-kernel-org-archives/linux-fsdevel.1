Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385062;
	b=urM5QapPTQP3UGlWpLD9kiSIfNxXP006XPj9G7p0q2UOGA0eoylHibra2vVpqeKv5sUC
	 9Wt62usxj1U0D06a7kYWPvDTk/gyXJCtXBIx8ab7GCKVbgQ+YwmquSs37ks88uvi2EQwC
	 QaXwc2gjodUMKTfy773z681w3CdT+l4EFGdop/oAVWHqZJMFR1sRTUDXF4bgL2kSDnIkn
	 da8CbRnQL6Rr4IFWouTbg2HrjxMTnbRyedV2d+ID3Io3TCp10FYTtBxsYdh8m3c+nXVqF
	 ieQDZrHqGjb5nah7fPD0ESft354QJX8FylJINtO/4Ak4UoE94zPnpxOOjdCJijR6zOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385062;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IyX/Bs7YWCuqIuY0Gejj0dt85s156iIq85nqfKl23Nk=;
	b=payyg/pyrzhWCbO9MAVcrejEGxJZ5WO/Ss+PE7iYktuJQbGeus+Stxgw8MFKuwWpid+v
	 Y6KmlgHqDC/dR9lzFQh+t+18tdovJPO1gc9BAngifqITmTWgVrsfi6mrmZyGB6OU22lXe
	 TGlzM7D/p1fcFhN0fhh8ZHMi1W/gkZNLL1MbHZ94YlJa6WVvw7pvcnfRncTFsjahYGpds
	 227rzw1fjYd0RTkVtjtGgTRZRhvWZlA0q8tlkN+ZT0zqEuLsU5leqH8BUrg+8OiJVk15e
	 4asaeF4akx+ZTm//5PyTxAFZYGvNyCKjwIvKPen0TniLlzdlCUhCZsQFocGa0ZqbCJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrQCeg5+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8F1606A326;
	Wed, 16 Dec 2026 01:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrQCeg5+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA0AB1F00936;
	Wed, 16 Dec 2026 01:37:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385061;
	bh=IyX/Bs7YWCuqIuY0Gejj0dt85s156iIq85nqfKl23Nk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PrQCeg5+lUyubuhJxqvi72FGknT/pvSj/UqojwZMYFW4GRvB0aABRdhtCoBpvwvo3
	 4QTIDdXORQVALSFjXuj31MfqMaynV1iVHhr4dyTEU1sWn76VsDrQWgIipjBGsAShHQ
	 bCY/t1L3zWh1nqwL2PsbR2aW8s6/FRX9gjDW35nGvm3u6CDn2QflN9kQGafeTnoLy+
	 xjidG4ZkZ5uMWQBxGUeyxcqvLQhhcEZrfqohYCWBMRdgjXxiskHU7fhQBkW9C5ROs4
	 dm6MifeFoKDehnJQGK6orYzd59k/jT4UZj1VxuQqPGPzuaGV3IUKu/V596DIdNL323
	 jHDihhHzALbbw==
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
Subject: [PATCH 03/10] rust: fs: make Kiocb invariant over T
Date: Wed, 16 Dec 2026 02:37:01 +0100
Message-ID: <20261216013713.2909410-4-dakr@kernel.org>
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

Currently, Kiocb is covariant over T. This allows safe code to coerce a
Kiocb to one with a different file data type. Kiocb::file() then calls
borrow() on a type other than the one that called into_foreign().

Since the representation of the foreign pointer depends on the file data
type, this can result in undefined behavior.

Thus, make Kiocb invariant over T.

Fixes: 5e15de179a20 ("rust: fs: add Kiocb struct")
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 rust/kernel/fs/kiocb.rs | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/fs/kiocb.rs b/rust/kernel/fs/kiocb.rs
index ca40def690d3..c73d7439afa0 100644
--- a/rust/kernel/fs/kiocb.rs
+++ b/rust/kernel/fs/kiocb.rs
@@ -16,7 +16,8 @@
 
 struct FileData<'a, T> {
     ptr: NonNull<c_void>,
-    _p: PhantomData<&'a T>,
+    // `Kiocb::file()` must borrow the pointer with the same type that produced it.
+    _p: PhantomData<fn(T) -> &'a T>,
 }
 
 /// Wrapper for the kernel's `struct kiocb`.
-- 
2.56.1

