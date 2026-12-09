Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839884;
	b=bzso/SeQl+9HrHTZ86Sn/twu2Ye2aOM2e0MLPFhT/+hSDs+DqqJBnXRlc0AmqhySNj9l
	 uNiTzTRdmQPmZZ3wQ9i7fOwgtX+XDdN+ija/s/QkqI40IOkkhndkC/kiobpQ/pBJ1pV5y
	 OklsWIiMXqDX5N5EpAz+NJ4fnW2w5Vn/95rYjIb/MMPRwroEAumw7XAwivEReQS5Onc2D
	 AZ/8MZmM5rndnoFuN/+doVdxX8vjc1onO5xwTqskfHem00i6035NU+vMNAGsOdzs8oiRs
	 pd3HSB/h1KwvSvmrWGj/fo+iUmAJKMBbHm89crJ24ta5VNm74f8zmymFoYEDa9S7QVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839884;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/MTPuVhqpR1mrP0mFl6qD/J/OV5HnNQWtLRvfUMwajY=;
	b=YbAlKCbYCmIIu3Jj6Ljf3UfsRhLFhq4RGse8qYoz4jmzH1DsFSCIFdKTonC6twqMMLme
	 +vP77yBWhpbncbY5oLtAaiHtOI+uZyJeysatv5/X4LmHgFf639a8K1DXNhrpmcl1uu1kz
	 3LTvHh9BgVbm1O6Wzv/GkLsymU5/lK/Or+xGGDKHfhrMYxmvuEq4wvN3aqKQz0B9g5yLT
	 36UCQY+BLnR5VOv9K8Xqakfwe0DGg1KHGA4ppjdb72U0YNcGzOmqOrxMf3M4UX1Z68vsV
	 A4mFqm6x8oWRabPYBRYfkry2iFAX9Rud27pil0yciwB8cqHEdwYGopQRafONyeWR74Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kEQCU2Um;
	arc=none smtp.remote-ip=91.218.175.130
Received: from mta0.migadu.com (out-130.mta0.migadu.com [91.218.175.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D333606A31D
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 18:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D333606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kEQCU2Um
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vUqiArJanWLgSUR12bKQWUf1/xi1PVmM7SoGgi2hdvI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796839879; v=1; x=1797444679;
 b=kEQCU2UmVR551BCGl5MB0fHH5llrEsRmPSGqTyEv6Dwcbt/nz1YjtNWHurKFWRwdsmPOjWKR
 0WvMctR1Ve4e2Ht7+Hp5Ni4/9xGD8c26o4W9UD/4u9V7cjsGwbP/VFHaf1VCQCDq6GNI3lNw7ci
 MrwrRddOEYEC1GjU0JMWZs68=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 2b5b1de3564b1334;
	Wed, 09 Dec 2026 18:11:19 +0000
X-Mizu-Trace-ID: 2b5b1de3564b1334
X-Migadu-Flow: FLOW_OUT
From: wen.yang@linux.dev
To: Joel Granados <joel.granados@kernel.org>,
	David Laight <david.laight.linux@gmail.com>,
	Kees Cook <kees@kernel.org>
Cc: Wen Yang <wen.yang@linux.dev>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/6] sysctl: factor out the registration body
Date: Thu, 10 Dec 2026 02:10:44 +0800
Message-Id: <5af791fffcd49cc634ff0f718bb1fd3f73d5db48.1796838508.git.wen.yang@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1796838508.git.wen.yang@linux.dev>
References: <cover.1796838508.git.wen.yang@linux.dev>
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

From: Wen Yang <wen.yang@linux.dev>

The body of __register_sysctl_table() will also be used by the poll
registration that follows.  Move it into __register_sysctl() and let
the existing function be a one line wrapper.  No behaviour change.

Signed-off-by: Wen Yang <wen.yang@linux.dev>
---
 fs/proc/proc_sysctl.c | 85 +++++++++++++++++++++++--------------------
 1 file changed, 46 insertions(+), 39 deletions(-)

diff --git a/fs/proc/proc_sysctl.c b/fs/proc/proc_sysctl.c
index eeebf813668e..cffc0ee75923 100644
--- a/fs/proc/proc_sysctl.c
+++ b/fs/proc/proc_sysctl.c
@@ -1326,6 +1326,51 @@ static struct ctl_dir *sysctl_mkdir_p(struct ctl_dir *dir, const char *path)
 	return dir;
 }
 
+static struct ctl_table_header *
+__register_sysctl(struct ctl_table_set *set, const char *path,
+		  const struct ctl_table *table, size_t table_size)
+{
+	struct ctl_table_root *root = set->dir.header.root;
+	struct ctl_table_header *header;
+	struct ctl_dir *dir;
+	struct ctl_node *node;
+
+	header = kzalloc(sizeof(struct ctl_table_header) +
+			 sizeof(struct ctl_node)*table_size, GFP_KERNEL_ACCOUNT);
+	if (!header)
+		return NULL;
+
+	node = (struct ctl_node *)(header + 1);
+	init_header(header, root, set, node, table, table_size);
+	if (sysctl_check_table(path, header))
+		goto fail;
+
+	spin_lock(&sysctl_lock);
+	dir = &set->dir;
+	/* Reference moved down the directory tree get_subdir */
+	dir->header.nreg++;
+	spin_unlock(&sysctl_lock);
+
+	dir = sysctl_mkdir_p(dir, path);
+	if (IS_ERR(dir))
+		goto fail;
+	spin_lock(&sysctl_lock);
+	if (insert_header(dir, header))
+		goto fail_put_dir_locked;
+
+	drop_sysctl_table(&dir->header);
+	spin_unlock(&sysctl_lock);
+
+	return header;
+
+fail_put_dir_locked:
+	drop_sysctl_table(&dir->header);
+	spin_unlock(&sysctl_lock);
+fail:
+	kfree(header);
+	return NULL;
+}
+
 /**
  * __register_sysctl_table - register a leaf sysctl table
  * @set: Sysctl tree to register on
@@ -1373,45 +1418,7 @@ struct ctl_table_header *__register_sysctl_table(
 	struct ctl_table_set *set,
 	const char *path, const struct ctl_table *table, size_t table_size)
 {
-	struct ctl_table_root *root = set->dir.header.root;
-	struct ctl_table_header *header;
-	struct ctl_dir *dir;
-	struct ctl_node *node;
-
-	header = kzalloc(sizeof(struct ctl_table_header) +
-			 sizeof(struct ctl_node)*table_size, GFP_KERNEL_ACCOUNT);
-	if (!header)
-		return NULL;
-
-	node = (struct ctl_node *)(header + 1);
-	init_header(header, root, set, node, table, table_size);
-	if (sysctl_check_table(path, header))
-		goto fail;
-
-	spin_lock(&sysctl_lock);
-	dir = &set->dir;
-	/* Reference moved down the directory tree get_subdir */
-	dir->header.nreg++;
-	spin_unlock(&sysctl_lock);
-
-	dir = sysctl_mkdir_p(dir, path);
-	if (IS_ERR(dir))
-		goto fail;
-	spin_lock(&sysctl_lock);
-	if (insert_header(dir, header))
-		goto fail_put_dir_locked;
-
-	drop_sysctl_table(&dir->header);
-	spin_unlock(&sysctl_lock);
-
-	return header;
-
-fail_put_dir_locked:
-	drop_sysctl_table(&dir->header);
-	spin_unlock(&sysctl_lock);
-fail:
-	kfree(header);
-	return NULL;
+	return __register_sysctl(set, path, table, table_size);
 }
 
 /**
-- 
2.25.1

