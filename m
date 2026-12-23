Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066301;
	b=s3/rpftNDH2fV2IrxHLQ/opfvR7o/DRaaZLMa4oX/Me8J5JjCNe3pKaZfC4LBqnWfTyJ
	 kX45jgnrW9CSRWfRXCi5egnPwNdXX/Fkf7dTqyGP7lGHj8+VoUI+jTvukdPv2ixDxJ4Ae
	 F2IHnS5FQtNmxiwN4FMx/5hnbINrA45mGaWHdSsVtlpb2i8lPIOI9CsVWzOUbp83oO9tM
	 dMT8JK6gapMsY6i4UDCEqUHMuMdfxw/05OqYfKZ2t1Pk1ggCGuh6EzOEiZ5fxkFiWrLPs
	 DVPFt+v6mkI/OmABilhYeNXPRtv/RQCK+W3yJdvVe00HXyukb9roiBmEfpSAFxNpVLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8MqV1MvLesxmN3/rfUDBWuo9q4DHWGVYLjI34L46saQ=;
	b=WOmi4zonDjA96rs7jO07DwwfxxZWy3hT33ykd1TOZMeGBR6p+OFBkCT8hBZWnSG2rWuV
	 a+H+iIIwATDD+QhSd8U3lq7HMXfp2aCgyQVI9apb40NSCs27bIN0ObnvHpo1VCoXkdFxN
	 UtnIRdEXkMLBmdzu7TjiIvKKq7ABIiWgiy2ngC1o/3VANC+vPbMN+/OgmGa9h7jx9JLZ7
	 vG3wn+QtKeTTpkH4LMJoh/JtvuF2Guax2imNxSLzz8B9bOYa9+UVTRBpOr3xizmvBKNeZ
	 G5mF4+QtIfNo5lqf7x1u1aEiOEBpp0oBdDQCA73vHCjRIZ3yE5cYZqos78qN14ZETmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGncg2Gs;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A0E606A69F
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 22:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1A0E606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGncg2Gs
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-560203069c7so21389851cf.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 14:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066300; x=1798671100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8MqV1MvLesxmN3/rfUDBWuo9q4DHWGVYLjI34L46saQ=;
        b=CGncg2GsJT4wE+JZ87hHxf6TYm8KlwQO2GXs6HIj1hUFuwuDZPIrrCID6r0CgRB3pK
         3+KZBU6Yx2xoaHEr0J90AFUBTNtrXKe2w+swS1m7IcgCpLmgU/G3EIJq6sEGVAFzMvNW
         5A+tIDBGJVTmP6gxzVZb3RDArplj2nqW7IqISgBA5dJ/nC1KiiLi93gXl9JfNs+Jb9Mz
         AekLRhPBYQPY8RRsn03iwq1ZR9soWZJOAuBYOYpU3ePgwoz5k767lOwZjXHV1GLg4WWm
         nvUaQxTfTEF/1NhFbUO8Vk5Z5eyM/PGGy0yfp/DUmvZa7WPqc/sFR2ccTXh343k19T7C
         gGCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066300; x=1798671100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8MqV1MvLesxmN3/rfUDBWuo9q4DHWGVYLjI34L46saQ=;
        b=CI9r3o53fZQe99AJxSmy1IRphKzJxTzWse3gv9E0sCyS92nuUJwYGje+liLIAx3Ske
         MvO37xg1FLVsiHRltpvm68fUWBxnta+32d5aNP38iOmWFAy7E//Z5z1gAZUXhnTqcEa1
         XSWOaBgDCqvQVurEdwHwo26B7PUj/7jNO03UpuMCjZxvBWhgMq88vWckxG3itVkEziHs
         BRTzonO0wpnv2Cq4nPXduQTzw36P1FGSAEn0p+iEWpF3DKdGSzd2r9vrdLmamoEo8kb8
         vDhiFS8UwB+3lGopHc+rhkuEVOVyahVL/jXoFueT56skdJ01RlS3fpZB1aiaP7uQayvs
         GpDQ==
X-Forwarded-Encrypted: i=1; AL+hErG/l1D39XBp9qaHtxeIglev+iU1oPZpEGqLRwsQmFl9tojILWLD/J7IeajUs/ZjhoGrw4DAU4IDssFc9CeZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFF09UoQnguY1VvS13F1ug0qZ6IzMbJy1Sq//EGSk9twwsg27uP
	NcK1+0XF3j0yhUYEJ4wXX62gR+MUtTMnOpvfqqioQvU+7fkxzmjTUzuF
X-Gm-Gg: AZFdTZe+N0KkwJpdfWwGDWr5ZTXQRsjAVpyzzBG8CadRSEgXtg2693MtRgxS8VKxzJa
	Cl/a9LUu5iZr8yG+cTM4zffry2YrciGk75BfagnOx38Axmgbxx58wveZBqbIESlo+YspHXTDC4j
	ml8uG0Nl5qqf+EQ2oajyRPqnyHa8leqwwF9r9i3bfCxYHfs5rLSK3bj4PKak+cXTG7SdpKFPs6/
	bnAw7m5btVfiVcqdrbh4r+N0pkSiwTBA1iclHCfbLJmXpCPPduM8vIDbs9nyKWj+5c0nSHXaJzw
	a5oIFxImC0huO1H5Cn29nY0Aw7Ix83VSOitw7zbFgxMoWtvTxT7SiegnjRZQ6cnLPJZvpp/2JJg
	NZdpwNWGPnwUXZb7rqVu23nS+eWF+12t1dWm2pASUcfnlUc8w7DACRhurpKIF9xhGdBO471TIjA
	jPFNyVO5/rRXQ2MuDrdTXKHAcSQ7nlvZWfUqGfVM+/G4pgYYCOkJ2f5mWPR8a2cQePjlV2w7mfm
	c+ajA1FloMHkfCUXRANWEXY15vXsucIkSqVH9zkor6AQNv5WlXxtvJU0Fd5PQdnOfcGSOYob8Oz
	PM+MaRztP+qfaqIAL5kXGHzFWNKyBRKGfT//WeOF1dyi/b3WXgKEFv39A4OH6ct2gCUVnOeAQZQ
	sjDQ23XdbrPl625DKcT+Yup95Fw==
X-Received: by 2002:ac8:5746:0:b0:55e:296a:d6df with SMTP id d75a77b69052e-5608f4a0964mr121278111cf.71.1798066299856;
        Wed, 23 Dec 2026 14:51:39 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f5e4sm120413896d6.27.2026.12.23.14.51.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:39 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: jack@suse.cz,
	konishi.ryusuke@gmail.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v2 06/10] ext2: reject directory growth beyond 32-bit size limit
Date: Thu, 24 Dec 2026 01:51:17 +0300
Message-ID: <20261223225121.304-7-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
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

ext2 directory inodes store i_size in the 32-bit raw_inode->i_size
field; the high 32 bits (i_size_high) are only used for regular files.
Growing a directory to 4 GiB sets the in-memory i_size to 4 GiB, but
writing the inode back stores zero and the directory appears empty after
eviction or remount.

This is already reachable on 64-bit kernels, and on 32-bit kernels with
page-sized blocks.  The fixed directory page arithmetic also lets 32-bit
kernels with sub-page blocks grow a directory up to 4 GiB.  Refuse to
append a new chunk when it would make the directory size exceed U32_MAX
and return -ENOSPC.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ext2/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index de6d95d8113e..55fc953782e8 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -556,6 +556,10 @@ int ext2_add_link (struct dentry *dentry, struct inode *inode)
 		kaddr += folio_size(folio) - reclen;
 		while ((char *)de <= kaddr) {
 			if ((char *)de == dir_end) {
+				if (dir->i_size > U32_MAX - chunk_size) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				name_len = 0;
 				rec_len = chunk_size;
-- 
2.43.0

