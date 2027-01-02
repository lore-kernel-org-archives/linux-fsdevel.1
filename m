Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798903843;
	b=n5k7ATGIi+JgdC1vvGPBBGgH+bW7gKWnsdcMicPcG2kfqTqXfkHN/x0PRpYTgnhM2+Q6
	 E1MWkJrDKpta5MD+0ZmIt92eoOPx7IgjwUbW3DxxBHhQu8CxhMO1FRvAQcY2rTiToQZM9
	 Q9qqe70Tj7/GDIFQUUruuhqGYEvIfmFqRLc5Il6+rNN+3WwWZqtS43goksdpmswgL2W8+
	 nEM6ZN/HYJNFWJOsLkSpaH/CDTS6EVqKHZgIj+qjL8flJ3hg1gO4CGOV3hb868OQ/76Kn
	 bxR0VSYTxDJ1dELP1Y86qTqh5QEvJ49u6q47Oc84M+7GJWamh88u/jyZxVzxKJCfrFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903843;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=0TJ7wenW/9h1igzVWKhGCUmHXUrdiXBylFObRlAbkj0=;
	b=wDPpk3rlU4gj6ScDss2wbs34KsUsqSxKOl+Eu33UroYtRnUYDLdghLPwjCs5rwlbuOZM
	 1Dag3Gx2IwN2RebEK2V350CLh3JUNzJPOaEGESQ8UgewTAsSAgF83mIFIkgax3OlhhUK6
	 m9rfgynuSdopil5CXjS4uA3lKZnH8GH/ake95WJOtYOc1xk5nnZPOrNn3HXoTmUGtCZ1t
	 0Moc0Oh7DcxqXTNqasY1HkBAm++wojCcguhpodj2xEaQWPL76j7xgsyUIRfO4jmAhHkSZ
	 XftVRZYgm5/462XpKm/XB0oBBwqWMv1H8db1id9uJgSisJ3cA3L02AwBktsL+d2OnoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9zMNO3H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B7D606A6A9;
	Sat,  2 Jan 2027 15:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9zMNO3H
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798903843;
	b=L4FGff7JlGZHL9Ylya1CCC9Ra84qgH1mb+0UzJ6t4ocj6xJD3VLGdEuhy79jH6x70k2J
	 wdjBxngFSJdlu4DMXqB6DmRX2sNv1raZCXMoiOHIszzY4NRW2r++eCh6DhDayQ29QnjBY
	 ZMkQXiAsKIN7ZzQqOf78EZipNDW29yoQaNb8nuLiJe3XrMh3sb6k7+TD3tARShWPsMrD3
	 lY3B7HZ6XMfO4OIHXj9HMXXRWlWz9SFzCL48BItoKf3CCaJYXkKKpA09SHHd/Dm8iqRlE
	 inm0TSvHcKYL57prQa2Ytesrz2CbQFK2pnN4B2FmiSiShJKKlFMMI5I6PEv4ttVR+yA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798903843;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0TJ7wenW/9h1igzVWKhGCUmHXUrdiXBylFObRlAbkj0=;
	b=K56IUbdiAAo9eD85KttZmvznw498qxo/x0LeEp6oyhLmwvksPQ6E9rwUF3EHfKcoFndK
	 heojmMWD6Sjv6dRZat1LKCTjJMqXgFgEoHT+jXaHQ81AbVeUmrAdKfg97M7Rvp4vnJluC
	 OKTUsz0Zv+LI0wF8QFZXk0ZkkOYzibDOPU7LrabSnfPn4wH3x72SGi3wWzbZ4PzuAZMd0
	 nBdJf9Mkoh0UurllxJyDsJIrFT5odD0LHdMUKBYseWM6X/5BW1b+VaamRh1z3/x3Se/dM
	 vXS6gKYiFWRr7a/oGQjXjI8BcMab+o3vsXnDN/xk9tmGmTXA3bzgb7vjwt/r1O+E/Yw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 84EA61F000EF;
	Sat,  2 Jan 2027 15:30:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798903843;
	bh=0TJ7wenW/9h1igzVWKhGCUmHXUrdiXBylFObRlAbkj0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=f9zMNO3HCnbB4oB9PFEj13fpJAjU35uXaxAS1DU20GBNNrREDGQZMB1H8714KMheW
	 pQAUWmx1UBGm+aZHnh+rmqBdpXZ5izCUQ2TJ8vaQvyueSK1ntDrZp8nIYCSrowa5aH
	 vCzXdR9F1MaUZgS4ZD4M2dQRKpUXUBTYxQRvv7/5d0nh/UVPiB+S0apEzBN9ex1yQI
	 enLezjZavn3hWlCmlBUlkvwCY0hu5u7See3JyzE0snYkA0GwtTs2qMRTPUDqtVszZh
	 h8JnjxR9wO7DcdBAxkWoGgyKzJ25D1Bv6sDnE/j5ru2+9EfpWVO+v13EdNnVYUsWQ1
	 mBKvFEJyQ5g1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1147A59610;
	Sat,  2 Jan 2027 15:30:42 +0000 (UTC)
From: Artur Serhieiev via B4 Relay <devnull+as211303.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 15:27:04 +0000
Subject: [PATCH 7.4.y 06/10] exfat: don't map EXFAT_EOF_CLUSTER as a
 physical cluster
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
Message-Id: <20270102-exfat-data-loss-7-4-y-v1-6-baf50db3c0d7@gmail.com>
References: <20270102-exfat-data-loss-7-4-y-v1-0-baf50db3c0d7@gmail.com>
In-Reply-To: <20270102-exfat-data-loss-7-4-y-v1-0-baf50db3c0d7@gmail.com>
To: stable@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Sasha Levin <sashal@kernel.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Chi Zhiling <chizhiling@kylinos.cn>, 
 Youling Tang <tangyouling@kylinos.cn>, 
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
 Christian Brauner <brauner@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, exfat@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Artur Serhieiev <as211303@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798903838; l=3627;
 i=as211303@gmail.com; s=20261221; h=from:subject:message-id;
 bh=SfmlVnAkzpxOK0/FXkQiOJEuCq+ma5FcHxnUUmKOHOQ=;
 b=FP8sJCj/9onTv2xxH8MRBf1LVOMq4J2NaDFPWUi7oijI6rDHCLEt9tRY05bihaw4JGC1wJ3ey
 WXXEbYnBNf5BQ8sLlQ0wCOqhpzWfAw4i2KOqei640z7e792EPz/KZCN
X-Developer-Key: i=as211303@gmail.com; a=ed25519;
 pk=oseO+TYUSXnekPutnatxoBBHJQJtL3v6MiPDrEoNTVc=
X-Endpoint-Received: by B4 Relay for as211303@gmail.com/20261221 with
 auth_id=1955
X-Original-From: Artur Serhieiev <as211303@gmail.com>
Reply-To: as211303@gmail.com

From: Youling Tang <tangyouling@kylinos.cn>

commit cce7ec5667c54fa043cb4bb93b529c94d9c3e521 upstream.

exfat_map_cluster() reports a hole by returning success with
*clu == EXFAT_EOF_CLUSTER for !create.  __exfat_iomap_begin() does not
check that sentinel and converts it into a physical address far beyond
the device.  A writeback that races with the i_size/i_blocks window in
exfat_cont_expand() can hit this: the writeback submits a bio past the
end of the device, and fsync() or msync() returns -EIO.  If the
resulting iomap length is zero, iomap_add_to_ioend() can loop on a
zero-length bio and hang a concurrent truncate.

When a range starts before the end of the cluster chain but extends past
it, exfat_map_cluster() returns the sentinel for the whole range.  Make
it map the valid prefix in that case, and return the sentinel only if
the whole range is beyond the chain:

    offset         chain end       offset+len
      |--- prefix ----|--- tail ---|
      |== allocated ==|
            MAPPED         HOLE

Reporting the whole straddling range as a hole instead would skip
valid dirty data.

Report the remaining range as a hole instead of turning the sentinel
into an address, matching the old exfat_get_block() behavior.

Fixes: 82a81a7352bc ("exfat: add iomap buffered I/O support")
Cc: stable@vger.kernel.org
Signed-off-by: Youling Tang <tangyouling@kylinos.cn>
Reviewed-by: Chi Zhiling <chizhiling@kylinos.cn>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Artur Serhieiev <as211303@gmail.com>
---
 fs/exfat/inode.c | 15 ++++++++++++---
 fs/exfat/iomap.c | 12 ++++++++++++
 2 files changed, 24 insertions(+), 3 deletions(-)

diff --git a/fs/exfat/inode.c b/fs/exfat/inode.c
index 2cc87b3fa..f6e89e0f9 100644
--- a/fs/exfat/inode.c
+++ b/fs/exfat/inode.c
@@ -135,6 +135,9 @@ void exfat_sync_inode(struct inode *inode)
  * Input: inode, (logical) clu_offset, target allocation area
  * Output: errcode, cluster number
  * *clu = (~0), if it's unable to allocate a new cluster
+ *
+ * For !create, *count is limited to the part of the range backed by the
+ * cluster chain; the caller reports the remainder as a hole.
  */
 int exfat_map_cluster(struct inode *inode, unsigned int clu_offset,
 		unsigned int *clu, unsigned int *count, int create,
@@ -154,9 +157,15 @@ int exfat_map_cluster(struct inode *inode, unsigned int clu_offset,
 	    *count > num_clusters - clu_offset)
 		num_to_be_allocated = clu_offset + *count - num_clusters;
 
-	if (!create && (num_to_be_allocated > 0)) {
-		*clu = EXFAT_EOF_CLUSTER;
-		return 0;
+	if (!create && num_to_be_allocated > 0) {
+		if (clu_offset >= num_clusters) {
+			*clu = EXFAT_EOF_CLUSTER;
+			return 0;
+		}
+
+		/* Range straddles the chain end: map the valid prefix only. */
+		*count = num_clusters - clu_offset;
+		num_to_be_allocated = 0;
 	}
 
 	*clu = last_clu = ei->start_clu;
diff --git a/fs/exfat/iomap.c b/fs/exfat/iomap.c
index e1447967f..82df760bb 100644
--- a/fs/exfat/iomap.c
+++ b/fs/exfat/iomap.c
@@ -90,6 +90,18 @@ static int __exfat_iomap_begin(struct inode *inode, loff_t offset, loff_t length
 	if (err)
 		goto out;
 
+	/*
+	 * exfat_map_cluster() can return EXFAT_EOF_CLUSTER when racing with
+	 * exfat_cont_expand().  Report it as a hole.
+	 */
+	if (!may_alloc && cluster == EXFAT_EOF_CLUSTER) {
+		iomap->type = IOMAP_HOLE;
+		iomap->addr = IOMAP_NULL_ADDR;
+		iomap->offset = offset;
+		iomap->length = length;
+		goto out;
+	}
+
 	cluster_offset = exfat_cluster_offset(sbi, offset);
 	cluster_length = exfat_cluster_to_bytes(sbi, num_clusters);
 

-- 
2.98.0


