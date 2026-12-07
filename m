Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654548;
	b=gyC3d+mTQDT1zZAf1LMgBJfoSLzhBr0mZQryh/IU7nQLi+YtMcMwAwSOOoiKM3qZcScA
	 eQzDGGmIitNNVFtvN6n8m8CEOq+/BP6mlmieNzsvK/TaCYifltItmnmjtLBcEAb3i90Cw
	 nVmu0/GTWLnAnssdJFry/f4Iz/a34gRDauaiDBQPzmjqG8YrPjLTbEqo2p0HRf0ssMS55
	 syDnGg+GqJ8C4gVtWJPZ5JU5swQZ6mgnvgoull07K+DbDxQCzpTHXYgZbzWfCVSnfM29V
	 wowjIBlz0+uQ0zVEdV62hCndMQNf0dPxVrXJWqjLlYZVSkCpC6u19Ke6OdctODjWieg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654548;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VPFCWnAECc+GrNvwa7K2ymzwoLFgM/Scm+Gp1qWTxYI=;
	b=D/KzgUlZmMRoN/5JtLzPVsioV9dWJO/SkTzyoVElt1i8ZpTeCYxjy775mIZNcZphSnXE
	 hn8/MUFI6ul3rw5TeHA2Zevih4+j/2O+KLYgDobAaD0D2BwIzb6NNQT+k32BOH+XzHsf/
	 xfUdK9zVk6RsC4hNUKJnx8WUyg0qrfp16PW6KKN4lvQsidEBMwn1bQYz6PtMGelgGplX5
	 pIBFHQRX7hOGk6arjzPFrOIiaUaPQGNQodygmju5/Rth3nGOSKWvU358GBH4cUrN3U5AG
	 ULLhW2TVI536bMKYncI+MXUTEmHebRo1xD9HqUXCpOSa1sc/vpH9hMZQKVyFGORVA7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRssqSbe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E4B606A32D;
	Mon,  7 Dec 2026 14:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRssqSbe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 328CA1F00A13;
	Mon,  7 Dec 2026 14:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654548;
	bh=VPFCWnAECc+GrNvwa7K2ymzwoLFgM/Scm+Gp1qWTxYI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hRssqSbeiK0a6aVi6v4oTvQ0X6GArb9Om8KxxvGUwCak65jzhRbJYN0YAQCPRhDBl
	 7ep6LJKBLhXkpPO1GtVNrOReydAGTUfTYWVS7ssS3t1g0WQmoXO8KzyCw+jJrLrHli
	 oVqrFHlOB6dY3lpVoQAtdZbBapQDdmYvUyPLLNgm33avvJ26UXgG+8ylS05ZFeYyVP
	 Y0nUCEqvLKhRdkdKTxVH9ou2fEOcOEj+JyubK5xCHudJ1MZSMYF0y0HE4hsRmQwji4
	 feVTJxmDzjFkn/9wJdbuaTE9dW9qLmCnp+4a+MaK0hiDfwPog8szv0ElqJg3Xq/3Fo
	 dNKZojtTMA6jg==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Mon, 07 Dec 2026 15:40:54 +0100
Subject: [PATCH v7 01/10] xarray: move xas_result() and xa_zero_to_null()
 to the header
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
Message-Id: <20261207-xarray-entry-send-v7-1-a49dd24aa827@kernel.org>
References: <20261207-xarray-entry-send-v7-0-a49dd24aa827@kernel.org>
In-Reply-To: <20261207-xarray-entry-send-v7-0-a49dd24aa827@kernel.org>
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
 Uladzislau Rezki <urezki@gmail.com>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 Philipp Stanner <phasta@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2773; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=EPnTDAmxAQ5OjvwvkhIEk9ZzO8Jb5yacUR6i7I1/9Qg=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrFsWoy9RPB2VL+uagoIkcjcO14A4LHeMHesWOI
 RXcnoP4idqJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxbFqAAKCRD6UCkIqsW9
 0P36D/9OutCke0z9ufw7n4PTujmokjPLY67K8P2P3how8WJ7B05IkBgzBHK6ocI8V9C6gdiRRGV
 g5cKT8IhAF+Y2RV8a1R4lb94vKE53ojgzJI4Q9G/rvlKUUYkw13hwbROw8XGWQ8KrnjclkM+PAj
 zd4fNy5/FIHERJouaoKy5k3vm0W/8RijoVkP9maYNtvbhBBvELNWBfCR7jitXp724qTkYGmqehz
 399ntx5cpLqN2PzfyMgNnRokF9yst5XkIuoLP+U+sGWkVQoJff7EUCHWZWfl+PeVyRjg/5dz0bf
 XSXN7hH9vmZyzQ5S1O/wo1P28Jf+ZuWSTKezhxPFYH9nhEOHIkAhtAP3UyrP7vUxMQ3YFANpiWs
 Bj5BLnzK/v9YhD6vqAOEsdB5a1YTrBNSiirn95bntqH6vyEMkrsvaEKKGyFVYhtyCh3CIDHZpaH
 PWrWMgEG8HecfHV1cOW9VxlRtl+wp9IAk2zTIex8sv56ba/wvCSGyilMwVz78MViyAQI/f5pbSH
 aPE/LFJlJLUKYlNAbp8ytqR8Nsmerwm9o9WBvISeElABH7xqtIPz49zwLfOjwRkYYyf4IhkQP1Y
 LQy63WkNsaK4OaN+OzaCLLuJBbCm+I9RpCT/3n5/aZoNQ4Xnx1ykOZmwGPDRf+JqHxNIcIq+6D8
 YzMiGm/WIry+30Q==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

The functions xas_result() and xa_zero_to_null() are static in
lib/xarray.c. Upcoming Rust XArray changes need to call them from
Rust helper functions. Move them to include/linux/xarray.h as static
inline functions, following the approach of commit 79ada2ae6615
("xarray: extract helper from __xa_{insert,cmpxchg}").

No functional change.

Suggested-by: Tamir Duberstein <tamird@kernel.org>
Reviewed-by: Philipp Stanner <phasta@kernel.org>
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 include/linux/xarray.h | 26 ++++++++++++++++++++++++++
 lib/xarray.c           | 12 ------------
 2 files changed, 26 insertions(+), 12 deletions(-)

diff --git a/include/linux/xarray.h b/include/linux/xarray.h
index be850174e802..db2520864aaa 100644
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
@@ -1437,6 +1448,21 @@ static inline int xas_error(const struct xa_state *xas)
 	return xa_err(xas->xa_node);
 }
 
+/**
+ * xas_result() - Extract the result of an XArray operation.
+ * @xas: XArray operation state.
+ * @curr: Entry returned by the operation.
+ *
+ * Return: @curr if the operation succeeded, the error encoded in @xas
+ * otherwise.
+ */
+static inline void *xas_result(struct xa_state *xas, void *curr)
+{
+	if (xas_error(xas))
+		curr = xas->xa_node;
+	return curr;
+}
+
 /**
  * xas_set_err() - Note an error in the xa_state.
  * @xas: XArray operation state.
diff --git a/lib/xarray.c b/lib/xarray.c
index bfe7bef80f34..49fbec5f6c38 100644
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
@@ -1627,13 +1622,6 @@ void *xa_load(struct xarray *xa, unsigned long index)
 }
 EXPORT_SYMBOL(xa_load);
 
-static void *xas_result(struct xa_state *xas, void *curr)
-{
-	if (xas_error(xas))
-		curr = xas->xa_node;
-	return curr;
-}
-
 /**
  * __xa_erase() - Erase this entry from the XArray while locked.
  * @xa: XArray.

-- 
2.54.0


