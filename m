Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493439;
	b=MvQkDUYQQTcEcXH3TaRD7/qlVnCakUeIj6ZgTkoigTb29OWjYkg2UolvBcGlyQasegqk
	 eBDFwqtCeT12/f9ENGtoYUlij/rSOpoe3QKDvlVAOVdaahCAD6A/HWSkJepagz1uK/6Wq
	 1pBjWSRLwtjbzvrtuW1Sy/f2gHFx8f8/7ibj8Biuc5QTkuxgNHFNMuSFmEQjSOSoIX3+q
	 a3Ll6HzlPwF6s8sCiRg5yL58jzRCV62BwW4U8dgYu5b5PhG9JDgkrnNtx1x0HzVqhKxDv
	 RzAad37i9gAMS5mVWQ8XCc/pAKYttuR02sfocfpPbUCQ+GOeh5VrayeNVXwG4wN611w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=6BIpc5ppcs3sEkr28F9NDgVZvjbakQtqwULzDmvfECI=;
	b=IEjMr97DrkZVN7HpwB7RQBHI/HiB3mm6MBv/wjdhpSO//wDw5xVdu8PtY2n1W+S/QtAb
	 zYobXmQcKYwF146Qz/3qMbtK2R45q0gOmlQqkmac8MEwYnFkk9n/TVRqMF/GVV520OO1d
	 rYUM37nlVHLNBUufi7SP56xTp9zplC4Gx/fYcqbZlg+HJnbW7qmXqndRnDtEZfPf8j3oB
	 uh/gfyJZFrSofgp20mX/XRLvEIYE3dxMs7s3MOIgLuAzzG8b0cpsDmCZQV6rk0tY8ydt1
	 Jb+lXJirEhDNa8KsuHWNaC2pWrgBb5bFMcGoylNaRiNY5DbEGcm2MlWgzT/X8RR7h4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=fymwlKDZ;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE3D606A32C
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 07:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DE3D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=fymwlKDZ
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5604006459aso4075781cf.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 23:43:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797493437; x=1798098237; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6BIpc5ppcs3sEkr28F9NDgVZvjbakQtqwULzDmvfECI=;
        b=fymwlKDZs0EB6UqThTOWINGFeJr2w0Nl0my2TsoiUUlb5IET7nwIu6Z4rqPvn4QMFV
         zJAAyLP6a0OiczazoAeVvK8PE5GqsAoD9fS0ym3kka2nS0xI67If7KtX02Kv4nM22OXW
         og6EgJOUJU2IcnDn2xLMHilnqrw8fx5xFIqMK2Qc5N88e9lYlBxPfne2xA2TZ/3+4sif
         JpkCVyvxDLwPRqCL/H8V2AqIUZtJZyJUDpjr5WrKuZ4ewwyRN0xy6gvgLu4kyg0g0RuZ
         dEXikp7yLirfrMi776TkI723Qjlp7C7F7qOh6CQeLLPR8Xu+VwAJOdTNiEBsVmDZR05D
         qXdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493437; x=1798098237;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6BIpc5ppcs3sEkr28F9NDgVZvjbakQtqwULzDmvfECI=;
        b=k5rZMlaafFRWutg3rkrtt2sajSuLXErzXxsmJn1Bj2vwP1gAZ/R3cpSu7NgiFbr2OL
         4yRIyUPLobTjFYP7fxx6+0VsfrobwQ8JGNl1hG3StSAhTrKlCRINUnivFuuDOLm2xSHT
         9K+muscMY6/XIE1jzqLSP7VdJu5ks17fYQbg+trhUeSh6xT7Qc7Ap5vdmfLYFQL94fqO
         +DLUwoFASt7fFdvX7X9ktBAYHe2E4NFVqiN/D/SnZUGIukXAbM0Pxa0KaDrhAtrAivDP
         TSrx6qwl/kzn3S9TLczxpw/7X05SSfRUEufxOwQ25gfRAlxCvNapXrr4XSbovDyCjO6o
         A3Rg==
X-Forwarded-Encrypted: i=1; AL+hErGaKR8JdAk0YaXfvHjS/vWUemSCDvNB9/sJAEPSQ54n2Wj1toiCL59ZEx6rGAC+86ysDBIW9+YbEq3y6Uvj@vger.kernel.org
X-Gm-Message-State: AB4q+uG8VanqEzIVdq0wSnBwvgyebLzDIk5g+De4URzylm79TZZkiwil
	C6KYPxhjqphGGvpyg63oCU2sTeoH+2mJtfZmjLxnuxyRgf9IYKs/RDrm5Tl+cfo+8n4=
X-Gm-Gg: AZFdTZcBfhcBGWFLx6txr3vPJebkzo7EkVIecLQDo8sBaOZbap1prdfROnQchHb4oxd
	B62lzyp2zf4oACvwoCV1ueOKUXRfiS6Oo8f5WgHVc2KDW9wUekziRtQOdcTjXbuSI72Pk9Cq2cT
	rYEHGFJR2UneaRW5Jl13TFBwzIK4sU9zUqktn9qCQzKNmmXhY292WGbVcEPNBRQammKduprEPL+
	Ho6R9ooJiYBn9ju7UMOiL1eS1gY7MpjgQ/a0cIZmo4fWGYTzOh+o+K93DfTJLyEIAAEz/L5sBvj
	BcPVCWug40jJsRCt+yyw9XR/98HgqH1sKWlIwpGLZOiEXk1IAwoRedoBFARDq7Inp8jakFPSBaH
	vYNWtaKH7a4BqTHAWT3z6uSvQxWz9cnc8yJ4SmKJw1+90bxA77EFB7QaMWFpoxhr4cWJYxBzhgG
	Tp7TCTQ9l7tXKSr/HCts/1igciIS8fziwfFpPkUClGkQltJTQwzIIwKrbxoCR/FinlaqOVr3VGV
	ytJmJokkKrEOvCIl5uQUDxsBfEGwA5aM7rj65G5VjzgFIMx0QNISWXBODijmlMFbSLgza83+Z/d
	q0BTnU1hOkh28zU3xF5FAZEFF9KhepuIccTYjrPmDxK8kcZl/vt+3bD9mkJLOmssYdkjr3m2v3r
	ojxwHpCfJUTwNPL/8vwAjPsAQUq4=
X-Received: by 2002:a05:622a:7e09:b0:55d:2e72:1a03 with SMTP id d75a77b69052e-56050aad391mr10350591cf.27.1797493437321;
        Wed, 16 Dec 2026 23:43:57 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08702fsm39016331cf.7.2026.12.16.23.43.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:43:56 -0800 (PST)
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
Subject: Re: [PATCH 20/28] mm/shmem: don't read zeros for a hole filled by
 a racing write
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-20-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-20-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 02:43:55 -0500
Message-Id: <179749343573.2329398.12160304307245022865.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> When shmem_file_read_iter() finds a hole, it zero-fills the buffer up to
> i_size. It runs without i_rwsem; therefore, it re-reads i_size after
> looking up the folio. If the file was truncated concurrently, it will
> not return zeros beyond EOF.
> 
> However, a concurrent write can fill the hole and grow the file after
> the folio lookup. Consequently, we return zeros up to the new i_size,
> within the hole's page, instead of the data that was just written,
> although these bytes were never zero: they were either beyond EOF or
> contained the new data.
> 
> For example, if a file was grown using ftruncate(), a reader racing
> with a write that crosses the old end of the file can end up with zeros
> instead of the written data.
> 
> Let's fix it by limiting the zeros for a hole to the i_size we read
> before the lookup, using shmem_reread_isize() like splice does.
> 
> This has low urgency, as it requires racing with a write that both
> fills a hole and grows the file. No need to CC stable.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/shmem.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

to make it easy - auto-generated by my testing harness

the comments are slop but the code is straight forward.
It just deconstructs shmem_reread_isize() into the two relevant spots

this passes all the reproducers (patch 19, patch 20, and the race i
mentioned in my last email)

-- >8 --

diff --git a/mm/shmem.c b/mm/shmem.c
index 8b0bd5ae8804..f6c1c18f5bdb 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -3728,18 +3728,6 @@ shmem_write_end(const struct kiocb *iocb, struct address_space *mapping,
 	return copied;
 }
 
-static loff_t shmem_reread_isize(struct inode *inode, struct folio *folio,
-		loff_t isize)
-{
-	if (folio)
-		return i_size_read(inode);
-	/*
-	 * Without a folio, a write might have filled the hole and grown the
-	 * file since the lookup: don't return zeros beyond the old i_size.
-	 */
-	return min(isize, i_size_read(inode));
-}
-
 static ssize_t shmem_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 {
 	struct file *file = iocb->ki_filp;
@@ -3769,6 +3757,15 @@ static ssize_t shmem_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 			break;
 		}
 		if (folio) {
+			/*
+			 * Re-evaluate i_size after shmem_get_folio(), since
+			 * reads (unlike writes) are called without i_rwsem
+			 * protection against truncate. Do this while folio is
+			 * still locked so a concurrent truncate + extending
+			 * write cannot detach this folio and grow i_size past
+			 * its valid data.
+			 */
+			i_size = i_size_read(inode);
 			folio_unlock(folio);
 
 			page = folio_file_page(folio, index);
@@ -3781,13 +3778,15 @@ static ssize_t shmem_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 			if (folio_test_large(folio) &&
 			    folio_test_has_hwpoisoned(folio))
 				fallback_page_copy = true;
+		} else {
+			/*
+			 * Without a folio, a write might have filled the hole
+			 * and grown the file since the lookup: don't return
+			 * zeros beyond the old i_size.
+			 */
+			i_size = min(i_size, i_size_read(inode));
 		}
 
-		/*
-		 * We must evaluate after, since reads (unlike writes)
-		 * are called without i_rwsem protection against truncate
-		 */
-		i_size = shmem_reread_isize(inode, folio, i_size);
 		if (unlikely(iocb->ki_pos >= i_size)) {
 			if (folio)
 				folio_put(folio);
@@ -3955,6 +3954,13 @@ static ssize_t shmem_file_splice_read(struct file *in, loff_t *ppos,
 			break;
 		}
 		if (folio) {
+			/*
+			 * i_size must be checked after we know the folio is
+			 * Uptodate, and while it is still locked so a
+			 * concurrent truncate + extending write cannot detach
+			 * this folio and grow i_size past its valid data.
+			 */
+			isize = i_size_read(inode);
 			folio_unlock(folio);
 
 			page = folio_file_page(folio, index);
@@ -3966,17 +3972,15 @@ static ssize_t shmem_file_splice_read(struct file *in, loff_t *ppos,
 			if (folio_test_large(folio) &&
 			    folio_test_has_hwpoisoned(folio))
 				fallback_page_splice = true;
+		} else {
+			/*
+			 * Without a folio, a write might have filled the hole
+			 * and grown the file since the lookup: don't return
+			 * zeros beyond the old i_size.
+			 */
+			isize = min(isize, i_size_read(inode));
 		}
 
-		/*
-		 * i_size must be checked after we know the pages are Uptodate.
-		 *
-		 * Checking i_size after the check allows us to calculate
-		 * the correct value for "nr", which means the zero-filled
-		 * part of the page is not copied back to userspace (unless
-		 * another truncate extends the file - this is desired though).
-		 */
-		isize = shmem_reread_isize(inode, folio, isize);
 		if (unlikely(*ppos >= isize))
 			break;
 		/*

-- 
Gregory Price (Meta) <gourry@gourry.net>
