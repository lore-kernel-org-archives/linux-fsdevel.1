Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617401;
	b=Af3/T0/h8s8oJ8TnWX9NzyDj6usBB+U8LuFMp48s7nhI68RoNu9MjFoPn3uST9kkRzwr
	 k3Ol0VHu9ZAZtkldjZsI/ltQWF7z4+vV5USvHWl3OCxU7CfMtRMro7Obum042VeR462+A
	 H5/7crpxy8mlWvLnr+H60YZ1ed7VzUURwZL4PIX8ECbDNqbftRSlO9NV1BLNKdbvI9OF7
	 6YEznXSWOGR+CGHmQ1GstOo/Fxz+QSsnkrLaXWAQUUcjnNTaqEeyVwogmlpEt6p5R38kN
	 dE+PmVzGuGjDDhmrov8MiCDJvOoNINrmcx/Sx2N4mFhfrXBrB8g3JKOjFFYKBFBDoIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=go+3+CwteY12dU4Da/1nbeyawYT8M01IA3PlguOClb0=;
	b=Q8PZZTeiVdqxjeiZKMWPNvCCSEDzhtul0UqMLnYh2uk2eATSuit9DJ0ikFOlNMwnG4rA
	 w5za0QBc22HDniuhrQLj5ecLqhY/LVhjEah65YYp9Mr9XASbIzPOl424ysjhNXMsMmGV6
	 oMpsmwQTtf7oBTPk69MVcgN7Xg+U4y6vupU7gTEtQ61QKvjWuvMc6EWuA4X4Y8vXlbx89
	 r2PxXUeBqIj9kW/ZOHP+vFytFLmTVavuFjw2QwgIBejiYJq37CZaCEc0b7GMrYkralSEv
	 pTmqD+N+//TA+nctOKjIxs4uta5ad+7olIQnfNMZA9otssIirJzMwCIJ6rjYBH81UtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RI3jzmmU;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BD9606A337
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 18:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58BD9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RI3jzmmU
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-53644b28706so25427601cf.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617399; x=1798222199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=go+3+CwteY12dU4Da/1nbeyawYT8M01IA3PlguOClb0=;
        b=RI3jzmmUeUntTHOlIupEU2+P1+oh1CsgpkF4hWX0DYgGKJu4fExT/v+KZlx7RFN8Nj
         jYvGCUi3Ni9n5cQgQ38ph0jvFfjfCIpCXISDhRNhI15mQR0G9RrrsXZCJsmKn+jM9SLE
         1Px1IUroMQt2FDT3ejqV3pjIiPp2txrANNnSV8goEVBZIklX40vKrIdn3G/NqZ7E45GT
         gCdQGmFOWyD2YwisIiHQPSbtnfvULyZtGwInRqiqRXnePPxjFR7qYIIEBvtslnzvBDPr
         dQRuqnQqHLnhl3+t3RK1vSVBf5ljXoucT/j65r0rY5/6JHE+VA9Oe5ZJoCabo7PoPHSM
         dG2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617399; x=1798222199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=go+3+CwteY12dU4Da/1nbeyawYT8M01IA3PlguOClb0=;
        b=bh7SbDGf9UD/G85ba5hmnLXSm0Tt6S1znSIqkCQIvdpQC6bYVWnDJyyfL9mrAkTPFY
         VK1am4NaneGY4cGkBIWKox5dXQuNrbw96naADpbzIQg70tukoSIA1dRNz4YKXjSfixyE
         ALc7zwpYdJKDOL7BTotdAjNolI2SK29Udxrk4zBtKLAVfED4djro5jq5JRYGS3nFDrFs
         FG26wmvxjxs60kEd5fDd2OsKzX33w5Y4tVjeklrPRLsAUhnl3cXU0RyurpvwSYBUZEDL
         MV+Zy3Z4wc0X9N4JMrqYa0QOFJAnx+KJ3ElWFsUNgbNG3ToG01LlQzW8Yn2pFWw3N9Ns
         plQg==
X-Forwarded-Encrypted: i=1; AL+hErGdZ4w4bbl8V07RITR2RUo/763pulhKzklZwkxfNpN1IOdJgBa8kgTgpMR8vXCnfyp98oectMBEbMoMGAML@vger.kernel.org
X-Gm-Message-State: AB4q+uHhfBasLg1G0YSuBJBznmZ2oHP14B71IeyaporV3Wv7NRavbkOC
	i6l8co5QOuj6+TcKtPGeH+eywrW1sB3HJdHbtHL8Qnv+Ul43ZIMY5THOvW1XBsSDeZoWin7E
X-Gm-Gg: AZFdTZdWfczxy4yjk7N8a1feb5oRuMHx2RLJy9MOFUxGZi/UFJF6962deog06i/xvNV
	INcxd/oPMcuWMTECcilZBl2aSmzBK6NpR9vhYD95o130UjmiBI2TrYlx+F44XCitbVUY4/FXeiD
	wh0795kbPL4upE/8aPnkwAv5YgGZ40e5HpeFE6m3xAd9nGYagj3pGejPVJTXH8MPEPz/r6Vfrw2
	u6Qe63xgtJy3EhF09IFRrL2ikpxtINL045z2ZFPiErqdvR3zZWILtt7MpisGqDVfjKwLIvdNFw1
	siTIzF8i9QW/e70XVbra+Xfo9LMeims6VFySYQoFiJx9OcpwOytYgsQSHRvM+o/Z8OopB4VE90/
	eQyydMK0Ak2u4NuAGKx8bEERRPG8x32i2DKvTHrLLEO7bx2JCq8A7rS+NglopnpS7EPevGfxKXC
	srpEje3D9tP4WjxmN1ZcKzVeZaKkv4m9AFZKj+lvQcxbo4E3eveBASqvExo7goiqFdnzKkUbXhW
	aI3EjOF2TdHdb3Dm9VdI/7v7VG/Lj1+sXl/SKU3KqyWS6Zh0OZEYNXoQ96WlZKIw4KYjJFQdOfO
	NTQe21MSy5jD8isKt2uIyUZakivLQcWHdO21h38P6afk32TmKvnlKu6e0bRFqFd8C64D/Sqz8m1
	SOW9+ulUMzVdVydtovJ7QJoCFbg==
X-Received: by 2002:ac8:5e4d:0:b0:55d:876:8691 with SMTP id d75a77b69052e-56050865ec4mr121394021cf.4.1797617399232;
        Fri, 18 Dec 2026 10:09:59 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e4dsm74671441cf.19.2026.12.18.10.09.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:09:58 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jan Kara <jack@suse.cz>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/6] ext2: fix 32-bit directory page offset arithmetic
Date: Fri, 18 Dec 2026 21:09:43 +0300
Message-ID: <20261218180946.77-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180946.77-1-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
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

ext2_last_byte() stores inode->i_size in an unsigned int and subtracts
page_nr << PAGE_SHIFT in 32-bit arithmetic, so the byte count truncates
at the 4 GiB boundary.  ext2_readdir() computes ctx->pos as
(n << PAGE_SHIFT) + offset, which also truncates on 32-bit kernels for
page indices at or above 2^(32 - PAGE_SHIFT).

Use loff_t for the last-byte calculation with a 64-bit page offset and
use folio_pos(folio) + offset for the readdir position.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ext2/dir.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index 5de32c221a83..7bb97035a895 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -74,9 +74,11 @@ static inline unsigned ext2_chunk_size(struct inode *inode)
 static unsigned
 ext2_last_byte(struct inode *inode, unsigned long page_nr)
 {
-	unsigned last_byte = inode->i_size;
+	loff_t last_byte = inode->i_size;
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	last_byte -= (loff_t)page_nr << PAGE_SHIFT;
+	if (last_byte <= 0)
+		return 0;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -289,7 +291,7 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
 		if (unlikely(need_revalidate)) {
 			if (offset) {
 				offset = ext2_validate_entry(kaddr, offset, chunk_mask);
-				ctx->pos = (n<<PAGE_SHIFT) + offset;
+				ctx->pos = folio_pos(folio) + offset;
 			}
 			*(u64 *)file->private_data = inode_query_iversion(inode);
 			need_revalidate = false;
-- 
2.43.0

