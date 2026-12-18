Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617398;
	b=xrUvfPBFxYA6Iq9IhMvlYOu0MCwQfl8Jq2ErRR/WfQwsjqpuvuQW54H3npXt7PMEhaGf
	 KpvoZ5RxObev5K7qG3GMZilV0g5F6Cu4lOyhAuJ6g2crVyVN8Z+o0sXjDzE/AKrpiKX4s
	 NWQvkZzTSgpFUcAz3VjRySqf63zskdYFAFDJn75zf+HRswA5/ZLJQNQoLQks+IKFq8tZZ
	 xRFTE3GDgdfymFXPRQ9YdtUdJo+9luZ/6P+bII1w6vmN/iGV7hHSOBSQ8IMWF4o5cdu8a
	 K0/iUPCsTSp9KvpbVBE4/RbTGdPLKmB4tMgy8nicQ/pmI4thWHkEzJ5/vFrmAaDJwbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zGKD5Zi+yUZht7HpTKrNqO+llOdKgx17BH35PqGWraY=;
	b=rXMvx/5cmhDKOquagzdMuwxeOTZrjR+KVwbjXGuSRjKvhCb/yGIuhegPxrZnctx738rg
	 eXcRD4SED0MLDoAGxJ8VhIQzMTSKqaROfmgVZTbTBQVYpN48w9fpLgZLB8817vhEKfScT
	 Lt6+zmFU86da5bXTfVoNFCA+iQSJrdnD6DIlR6UQK9EZXXFwjoVmfSb+Pxl7Rj+2ii21L
	 BwHrP/jRViuPzuqrwaiQ5c+oNXsHA5dK/dR401yB3aSX755tSdoPW8o2yOalv6mADW2Az
	 xqYiRDYJWghMxxI40z6vLKboLz8tvA7WNJPCeHtPMNjj69n6ijCY0z40k0zWi+LJEQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqs52JUX;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 132A2606A332
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 18:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 132A2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqs52JUX
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94a7badcc59so212386985a.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617396; x=1798222196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zGKD5Zi+yUZht7HpTKrNqO+llOdKgx17BH35PqGWraY=;
        b=aqs52JUX8anhyHo9c1GZuvSBZtr0kC8xFopESrQDBPA5HjMVWamz1SJbqUymimbqZx
         FlkU2hLiFhN0rGGYoQtNfE6g+72m4WP5VURTe5iW1p938D9bpJrjqgo2VASmJSWyI1Qh
         +EQDJIumc/Jev/TRl41Lkb7kuLfJKPEoASrumRF1tJeDzLb9SiO/LEP0FPLvW8Fnah3i
         swzM8xGbmAlxLWEm0JCfI4kgISzclBzKtQpX+UoB0G8kYCUActlC/jJdxY2gBtOHLj5e
         BKsGZxACl7rVqmBH+qPK+1vFRUZXa58CzgidhBfBEluibjrm3bCfA/rcAiqbFulYXIvH
         FXlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617396; x=1798222196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zGKD5Zi+yUZht7HpTKrNqO+llOdKgx17BH35PqGWraY=;
        b=Lfm4d8qD0nB3E0ie3VSNV7/nlQqxQKojORXtsllcfhOIeHO2ukCIi9w1/KIWCDpF/i
         F39wsX99ftKaSQFBJHs/Esw8b331lgMFUIZCIY0K9xFUOdUOR9+SzG9f6VVEl1tteNKO
         UW5IZcg5ITEJmP+faqa3E4C1CVmm2QMvdoQTAl2SwjL1y4ifC3zXA0cbyT5Zje4Cvz4d
         brX6nZmNbzb0SDO2UVkZysiOfdynbU7wIR0XqM8Eoq8iCZHwkzTTX5xPJ/ceb0KUNP/L
         VTTJraUV8+rldiiomaaIdPETuX6CrIwBbIPqmYHYsQxWcRHg+y+CeZWYWmu1IzVvscCC
         dKyg==
X-Forwarded-Encrypted: i=1; AL+hErEXKok+z9AWUWCpw8oFfLDBTEdo1/2RtDbv+YbpjUGXqKqZPMxu6/246HbeO6AzBzUnixrO1t1S9pKtrTfh@vger.kernel.org
X-Gm-Message-State: AB4q+uHz4dmPsoemgv4eDRpYEXNoDGYztIc1IwuBvlkL7rWQCLFBMxBi
	Gv0scpUBSCJFUZeMT3BkvYoh85ZgzVJLIUYAQWh+a2vWAYP4o85vzRco
X-Gm-Gg: AZFdTZfQ88UFLh0Kgq0YJdudtVeIa3ER0+QqRluOrMDgzk8ttMB0lHHHS+AalCpAMH6
	UZyZtR2UDKRYt6wF6bxgCd9I/3VsTxNYSH2Fw2WbmWZpEkDu/jppN9GtMrufkTF4AGnFLOpWfZB
	JxHMcqbmPgpxMyLtkz4aTAxIRNVRIhT87bZD9Bm2Pi99Pim4sMe+8s8mYvXVK+aa/q9r1axAVdX
	NlC4NGJARnCK1RA3t4Tyo0rzJnK5+KGQQETahPL/ya4fJpVF0rWkhcYWvsy3MWUyVWRW0GSDael
	cfW6s3kMUl6utIa8pXKOv7SJCo7DbcRk11vZ4UgmcdDU4ezNGo68eumMl8qwUaZXfsxulI8ZpQr
	BnZK7t6UsTN35kBdQVXdw5QDoUXndy8AGlQpxXxJv5nEruRc63jIMT8D81b5QK2cuDUBjTYa1BB
	1AbHkTT3SHznGzXh/tDa5jJJiJ6F7nrsjB7RN/vdaQb2b10ZLNFS6xjGJvI/ctM7fozC0rEE5vC
	OgUq3cQVKmNffqUaUn4BXI52jsZoUk7+im9LQegs/R4Tx7zqZWSRtfaFROtRauUGE/r6L+fwZBh
	C1icxjazBiYgg51n7G6S8GClyY+uJFwBCEj2w2RriAub3hq034ReMGlAHY9wxyUfWGfN4LP5Axi
	Kvh6UItfU/PI5ZaJnQFjrr4z8nA==
X-Received: by 2002:a05:620a:4447:b0:950:fc70:1b76 with SMTP id af79cd13be357-950fc701d01mr312818885a.49.1797617395845;
        Fri, 18 Dec 2026 10:09:55 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e49f3b6b3sm553261685a.6.2026.12.18.10.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:09:55 -0800 (PST)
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
Subject: [PATCH 2/6] nilfs2: fix 32-bit truncation of directory page offset
Date: Fri, 18 Dec 2026 21:09:42 +0300
Message-ID: <20261218180946.77-3-ndokutovich@gmail.com>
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

nilfs_last_byte() computes the valid byte count in a directory page as:

    u64 last_byte = inode->i_size;

    last_byte -= page_nr << PAGE_SHIFT;

On 32-bit kernels the shift is evaluated in 32-bit unsigned long and
truncates modulo 4 GiB before subtracting from 64-bit last_byte.  This
becomes reachable for directories of 4 GiB or larger when dir_pages() is
fixed; fix the helper first so bisection never exposes the truncation.

Cast page_nr to u64 before shifting.

nilfs_check_folio() also formats (folio->index << PAGE_SHIFT) + offs in
its error messages, which wraps for pages at or above 4 GiB on 32-bit
kernels.  Print folio_pos(folio) + offs instead.

Fixes: 985ebec4ab0a ("nilfs2: fix potential out-of-bounds memory access in nilfs_find_entry()")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/nilfs2/dir.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
index 7686ca9228fc..ccbea092be23 100644
--- a/fs/nilfs2/dir.c
+++ b/fs/nilfs2/dir.c
@@ -73,7 +73,7 @@ static unsigned int nilfs_last_byte(struct inode *inode, unsigned long page_nr)
 {
 	u64 last_byte = inode->i_size;
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	last_byte -= (u64)page_nr << PAGE_SHIFT;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -169,15 +169,15 @@ static bool nilfs_check_folio(struct folio *folio, char *kaddr)
 	error = "disallowed inode number";
 bad_entry:
 	nilfs_error(sb,
-		    "bad entry in directory #%llu: %s - offset=%lu, inode=%llu, rec_len=%zd, name_len=%d",
-		    dir->i_ino, error, (folio->index << PAGE_SHIFT) + offs,
+		    "bad entry in directory #%llu: %s - offset=%llu, inode=%llu, rec_len=%zd, name_len=%d",
+		    dir->i_ino, error, folio_pos(folio) + offs,
 		    le64_to_cpu(p->inode), rec_len, p->name_len);
 	goto fail;
 Eend:
 	p = (struct nilfs_dir_entry *)(kaddr + offs);
 	nilfs_error(sb,
-		    "entry in directory #%llu spans the page boundary offset=%lu, inode=%llu",
-		    dir->i_ino, (folio->index << PAGE_SHIFT) + offs,
+		    "entry in directory #%llu spans the page boundary offset=%llu, inode=%llu",
+		    dir->i_ino, folio_pos(folio) + offs,
 		    le64_to_cpu(p->inode));
 fail:
 	return false;
-- 
2.43.0

