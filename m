Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761095;
	b=3NZTjCeDk4ik7uxpQyK1zNMOTVd2FwHuhrPyXUme5VqPA8Q7N/G46C3w/4IKvl3UK5IT
	 10y4PpBvAIekGbzFoHQEAxI+15I9IUosjEiAUKuOdfvQXtp745UyLPF0ANe6X7ajmnKqT
	 8vNYOthwWPuv5iuhIaqCLBz6/aIQXeUDTSjQf4/oaP8PacYw7Vh6v4p29mv84pglCDQDl
	 XhkuFE6uy+PTHf2vlMltMtZFFz20v6qFtsgLIO5G0PwIAYFxO08LEfbmJ12Pu5R7VHBs5
	 n2Q1CJWWMP5hwexG1jNtzKAgjwnVAspVsHSkCVLPlWKvuSrMPFEIU0aFrQx71PvIYkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761095;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ja4VmhpR1HLn1/Gsk7iN1Rapk1oFfpHhKe02m94Kgi8=;
	b=U8khbfM8yf5nUITVjq695JDHZSEXhYHxP2TckGNdZTyAHEbOgRvXE1JO4WZRPqg48UMJ
	 Sbrfg3bvUQQsNrIv2t9d1fa7rOCVKwmLRW1v6u8TIbJRZVHLhwQIaMCYNMIj5CK/sj6+o
	 a7ci32hbJyVDdN5uF+sF0dctNuds96NaspgxCreHlcgYOTYRmb/sN3H+w0AfTIRYKCDg2
	 h66xGWAhhhjhfZHABuER9hyp7J8PqSIyetYmapTLQPZvEmyBmrxiw4xv/WzZyTceo6+Kd
	 +/KSekxfYNssaaqg9+PfZbbZczU9N0NWp+gCRFbjkob66yP4BiEB6phqSK0Iyffedew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeMuw0zn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25EBA606A334;
	Sun, 20 Dec 2026 10:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeMuw0zn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 642701F000DC;
	Sun, 20 Dec 2026 10:04:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761094;
	bh=ja4VmhpR1HLn1/Gsk7iN1Rapk1oFfpHhKe02m94Kgi8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QeMuw0znVpyRs54xVfof2K6xMZq6F1Z+DUsK18MlFM8hltiwoKaf3VWlQY46NfCdY
	 wkNDRNHXC8uJ2657jxnKshUqZ7l45vOafQ4el5IHSSwy3MV4bq2fJjUxGBDpR9CnnZ
	 7k1W13SytfNXmvSrEiyCxrJjWHl+jBNT3cr2C3KwKnm0PYoReplMBIsqUnXjW9SAom
	 WZhzK2Qs8DaLiQU7DMMKBMD2Wu5q5c+Y0HvwOvY7JQHBc1LRQj85mH4I36zWmU+11w
	 m4fgCYYsQVEgF+1JDeVQGmYTxqIyGO1NtvunCBbhdB8Jbs4mtUkG7ZGBrerLjdiuDO
	 4/ghSCZHxCO8g==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Sun, 20 Dec 2026 11:04:02 +0100
Subject: [PATCH v8 1/9] xarray: move xa_zero_to_null() to the header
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
Message-Id: <20261220-xarray-entry-send-v8-1-c04255faf9f8@kernel.org>
References: <20261220-xarray-entry-send-v8-0-c04255faf9f8@kernel.org>
In-Reply-To: <20261220-xarray-entry-send-v8-0-c04255faf9f8@kernel.org>
To: Tamir Duberstein <tamird@kernel.org>, 
 Andreas Hindborg <a.hindborg@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Matthew Wilcox <willy@infradead.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Uladzislau Rezki <urezki@gmail.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 linux-rt-devel@lists.linux.dev, Daniel Gomez <da.gomez@kernel.org>, 
 Philipp Stanner <phasta@kernel.org>, 
 Mukesh Kumar Chaurasiya <mkchauras@gmail.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1779; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=QDTPspp3KeFkvvX4O7Ngr1/XlQktOarzcQoKp3BmRgw=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrJ6gbcsorn9/ToVnY0i1Z0kQP9jaJiGkWyZ41F
 3s1RmuTk7aJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayeoGwAKCRD6UCkIqsW9
 0BdgD/sHT6EwJHc7UBagacK6FobvMv3JS08RO8JFDSD1dAuTnwZKE2QmP4gapt3jp22QbffCIXP
 EqQE0b+36JYVFzIoLMYFqsrqzAue5ezcgdBfCA9Q8s75gj2y3iPFDrJPXRlMuQoJMJzejLzpLpD
 AzEc5lTjLla3/aLR8n50mUggYzVNFomYINWRQwXTlUBCyLHGYQlTqZg0NOfBGMb52Y7zEXh3gDn
 +7qMqzG9a/vM5f4tK5AiNP0jFixjnlgwAd+xgtujVVQ6vuSFK3LA39R28qffo0zVheB9ZaOGzQr
 JQ6OLsQGHWMaFRN5M9zbQcdEkVLevYk6EAy0J4ATfk5IszSV6ys7Onm1dhwk3oJRiO2YVekPXNd
 7tXjrOn0MKBjb5KKFhzUBd8yArXVtC7tpRWK3PfnWwW2cxAR9DKgEtReGOMBysvUyLfkxdvObTQ
 e8guJPXDpW0vfnxa3ODvPE20K99LT8FF3c05KAF1ltPHaYJJ896buUvAfgF3hp17FE5+aCFGyBx
 LaUttgurOHbg7JsZueSBin06Ihw4LTbAlXyjza+jy/q7SOxT3Uo2wHv5qes7Lqbd3pNZgkXaixb
 +IqjQ3rvMi1hW0B6sRq5JdVQRz9xYyUYPuwucy7usZDQigtKdpGLVkcwRjL7EMpXOHX0IamgWtc
 BsBLKvxS6EdMQsg==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

The function xa_zero_to_null() is a static inline function in
lib/xarray.c, where commit 74e2712b14e3 ("xarray: extract
xa_zero_to_null") added it. Upcoming Rust XArray changes need to call it
from a Rust helper function. Move it to include/linux/xarray.h and add a
kernel-doc comment.

No functional change.

Suggested-by: Tamir Duberstein <tamird@kernel.org>
Reviewed-by: Philipp Stanner <phasta@kernel.org>
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 include/linux/xarray.h | 11 +++++++++++
 lib/xarray.c           |  5 -----
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/include/linux/xarray.h b/include/linux/xarray.h
index be850174e802..a4b53bd4fc13 100644
--- a/include/linux/xarray.h
+++ b/include/linux/xarray.h
@@ -191,6 +191,17 @@ static inline bool xa_is_zero(const void *entry)
 	return unlikely(entry == XA_ZERO_ENTRY);
 }
 
+/**
+ * xa_zero_to_null() - Convert an internal zero entry into a NULL pointer.
+ * @entry: XArray entry.
+ *
+ * Return: %NULL if @entry is a zero entry, @entry otherwise.
+ */
+static inline void *xa_zero_to_null(void *entry)
+{
+	return xa_is_zero(entry) ? NULL : entry;
+}
+
 /**
  * xa_is_err() - Report whether an XArray operation returned an error
  * @entry: Result from calling an XArray function
diff --git a/lib/xarray.c b/lib/xarray.c
index bfe7bef80f34..cb6e961b4e99 100644
--- a/lib/xarray.c
+++ b/lib/xarray.c
@@ -437,11 +437,6 @@ static unsigned long max_index(void *entry)
 	return (XA_CHUNK_SIZE << xa_to_node(entry)->shift) - 1;
 }
 
-static inline void *xa_zero_to_null(void *entry)
-{
-	return xa_is_zero(entry) ? NULL : entry;
-}
-
 static void xas_shrink(struct xa_state *xas)
 {
 	struct xarray *xa = xas->xa;

-- 
2.54.0


