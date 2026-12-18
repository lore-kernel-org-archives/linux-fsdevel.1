Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617407;
	b=oMHRUe7aV88K0ZKHuWm5IYyrjl7kHp5d+4u3BLQq5jTVd1RmHndsjzrxMaTcX+HvIGM+
	 JMYZsqfVFMh5hUXmS2QKPtGUiTN5k+3rJ0Slb2M1uOQKmvV7ISPn8rRC3cjxtsBwHO9K5
	 8brbKqo1XtUdNc5CP0byrndn0kg8sau9Y8gQTY44dp9hzAiGsXAjZSRZJVF5EaXLpaoQO
	 sSdQlSCa4gXNkYnLqUcO715ssALdcqo57CAolRZ1QdkIO1JDivAUv60U4zarZWsYiCyRV
	 UCV8RoUAw5m1xoTz49sMjN4f4BobmJGveDxReI6ndeq44rhy4m9ofu5PsyGTrmhEuGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GnnnRg0kD6zxIphxiKX6eHx0VIKNKe9mHQt4afZZcj8=;
	b=j3K20xgnyUilvQDE7ZRyHfwpypNoRZCslPOU1nihCR/4zCMWJ2p2ZDEkn0srptsCCJXx
	 b3gBYzjjVdmWV0zW4LrMZr3XCxKvT2Hrmj35u3nyLzK459gziLcNShCtKCrIjI5rZT/76
	 W+kHjbVAR3d/wJ1SkcmXKJELxA4hXdkKfysFMNKEKl89pBYcNS2s25ofvo+WcmNP/NjMA
	 o3q33FiQlF39BfauiViOrFbrlhLmpwg7O6YWyWTCXUGJtgbreBONJvcZhtjQ1hzP/GKLa
	 Bt6gF/QNgr01ciUykfVN/jglhk+M+sPkM7FpZYTgght8w17pmht2/PiMuyx+eLwh4IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FaXzgQ2C;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C34A2606A33D
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 18:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C34A2606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FaXzgQ2C
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5604f82e240so22801631cf.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617406; x=1798222206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GnnnRg0kD6zxIphxiKX6eHx0VIKNKe9mHQt4afZZcj8=;
        b=FaXzgQ2CL7Sahd9neDUMgMZW8QDGcLdpKwYM/OnAJtQOdvsLSl4X70nusT2vyG4edW
         urkgvEqB4lS8EzFvqnWMl8jTxwYb4zkZrhc3nJpLeWjVUowY3sFWO7ULNxS19yo5gZUF
         3yOe4EWbABo2Dx5NBQmEWXqEKw1VTIoQNYqkSugGeqVlr2qXwBOO/G3nsDibZmS4Fwa7
         Ml78JP1FQYri4HPUem7UKHfeysai40VMxGYRv/UToOJEixjAfqxpLj0tooi+mTNEL97C
         MrU4xfADJuOYcQtglSSYm8IaiEK4Ct+hnFcMdNgeOWG9czmGZEi5QXXQSGfRf6lXOz48
         4enw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617406; x=1798222206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GnnnRg0kD6zxIphxiKX6eHx0VIKNKe9mHQt4afZZcj8=;
        b=eFXhJU8FynvEptiflyQLZefwnDfND832Rg0uaqsRkqwLl4eq/AoF4d/hIpL7AeT9fg
         LP+IVaiEjsmMW+o7l6xu2+A/G0k3y+4XnSLPx060pEI2LckilpVtBV2aUZtl0diaAIjM
         PebbDoNB7X4BCAngL0fWkdCGn3/N/odHGZL0gbWLnx5j1iMnXvjNQx/XSQvhR+173RjT
         lO/keZ7TX5CZ4ATZX/eQryPEu3KvbVQuvx9u+IkA5OBHNsEhIdgXeoUeks1qG3zDue8x
         lxMluDgdqZ/xbL+t5glZi/4rMcNfMUOXRC2YDod4xX/+d3D9t175fSRofhxzdq1Yhi91
         HB3g==
X-Forwarded-Encrypted: i=1; AL+hErHfcwKKKfjNlQ9WDBjxepYtpMg66lj7IadSzMXMflzRhJ/MmwI1sEuRb7s3v9uy73CNM4QEOPNpt0Pniqi5@vger.kernel.org
X-Gm-Message-State: AB4q+uHbmkBCSzgY6Q6iNcHcYVvO1spGAZHi4a+UBqxQs49pshqS6EBu
	L9VE/ftHKHWwf9ODG9j517zKyuCIko0wJz7L1psM6bWxZB7Eu1hpQJxQ
X-Gm-Gg: AZFdTZfd+DChcte+/jG4LxehUDps5Lj4fGPqHzHo3qLShCAM3YGKozIOFv14CQsvPiS
	9RMLZaqw9K25MGWkuXorWoq7r0T3X0MqKcZT8+bHQLx/F41dtVtzSmEsU0NpDcM/2pHCAqxV2P1
	QzAubthsruy2G2Nbyrl7yETev6pai2yxc9pI13wIKNO+QcMajERN5EsKexQf+iZDoRKakwDJ1hY
	5S1Twa6x88mcXhSsU9ZXDRfC0/7CgZPz1Tsp6Vr6cCaLAdwQkzm+ZA4KAZ6lHPfqX4ez9b4ScEw
	IWNlsme7RRGfM7rtqnLMt16/1aXfl7fx6KA9r3TK2Msf5MWg7hSzGz7TlD0VJFJ7Mt1UcvREqvX
	TTqPq8vCDGiJllvE13/QtO4cdHPOboRK7UQDlMO5Le60ityJQgg1xjS/uCdz+W5i8+QL2kv58V0
	B0Aym9H0Keqxh3WNOgYCCm/ObFfwR3w7Q2g8WvB/NdjzSavWuNP4S37Rd8Xx8Sku44j4h0Vpa+F
	Hki61xBJ7lml5SpzYSvkkw7fkUHGk648X7Sue2qgyPfuyqE9WP8/su622x1aSqKvGP7rduVccEi
	CCZb52z79mD5VJfUiZCnwVCdITa4g+ELIkgShRRExjllmdM1LeLDdm+kItYD3RynzOhmkS2sSlO
	ZVSX27iOnfRZchbhh3m6eTF9rqw==
X-Received: by 2002:a05:620a:3186:b0:94c:6567:1f8f with SMTP id af79cd13be357-9504b60b435mr624713285a.4.1797617405659;
        Fri, 18 Dec 2026 10:10:05 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f174353sm709182285a.41.2026.12.18.10.10.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:05 -0800 (PST)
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
Subject: [PATCH 5/6] qnx6: fix 32-bit directory page offset arithmetic
Date: Fri, 18 Dec 2026 21:09:45 +0300
Message-ID: <20261218180946.77-6-ndokutovich@gmail.com>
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

last_entry() stores inode->i_size in unsigned long and computes the
page offset with a 32-bit shift, so the last valid byte count truncates
once a directory reaches 4 GiB on 32-bit kernels.  qnx6_readdir() also
computes ctx->pos = (n + 1) << PAGE_SHIFT in 32-bit arithmetic.

Use loff_t for the last-entry calculation with a 64-bit page offset and
cast n before shifting the readdir position.

Fixes: 5d026c724220 ("fs: initial qnx6fs addition")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/qnx6/dir.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/qnx6/dir.c b/fs/qnx6/dir.c
index 56bbaffe4b44..165a41351d55 100644
--- a/fs/qnx6/dir.c
+++ b/fs/qnx6/dir.c
@@ -38,8 +38,11 @@ static void *qnx6_get_folio(struct inode *dir, unsigned long n,
 
 static unsigned last_entry(struct inode *inode, unsigned long page_nr)
 {
-	unsigned long last_byte = inode->i_size;
-	last_byte -= page_nr << PAGE_SHIFT;
+	loff_t last_byte = inode->i_size;
+
+	last_byte -= (loff_t)page_nr << PAGE_SHIFT;
+	if (last_byte <= 0)
+		return 0;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte / QNX6_DIR_ENTRY_SIZE;
@@ -136,7 +139,7 @@ static int qnx6_readdir(struct file *file, struct dir_context *ctx)
 
 		if (IS_ERR(kaddr)) {
 			pr_err("%s(): read failed\n", __func__);
-			ctx->pos = (n + 1) << PAGE_SHIFT;
+			ctx->pos = ((loff_t)n + 1) << PAGE_SHIFT;
 			return PTR_ERR(kaddr);
 		}
 		de = (struct qnx6_dir_entry *)kaddr + offset;
-- 
2.43.0

