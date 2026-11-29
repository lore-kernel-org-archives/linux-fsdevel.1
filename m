Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943125;
	b=HOGju9N+Dkzp94i5oIhJXS5ZyZC64Vl2uiRZKdlAmKBu2YuE0UFNimvqNoiB92UkbW8S
	 zjN4nlsApy6D69rHFmSu2K6mcYrj3plbVCO81XDkqoB29LzUp/l6K9dzZ3NJIeDbeawUc
	 JZwLQfEP2W0S+3blBLUYvHLMnDRwoovSBG2pA1YSC0t3A/CnXEp883YJRCPAY0XV0eAtf
	 yUez3ERdsylUBHfFDDKnKFhM9DMYOA04xGIqYSd10ikugNlTwxFLzi8Lt0NfNJJ0fyRcs
	 sSLLBIefK4qELHiUBiSMBxomeJUGOLQYjeqTAjuPujhg0PyHoGuQE7k6GysvjLHrhsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943125;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1ZZMp7x58TBMSv3MPvXYfbJ+jiK1BkwGc7zY3/tHGUU=;
	b=rJSKCbNgkKS2cDxTiKhaRPvmubPL4A6TyHJ5PnbZnf8ru7CpgTQXmigbLWGfQbRvMFxw
	 aX+CyFyVgpbfaNQY1IqlAzdBb2exxdZwX8cjU46Xx/BnWS9OmcokNL5XvTg3T82QphfDX
	 5+p/NWxB2tFbqZUSgTLeKhJMNgWIzFM4A3uAE2j79MlybWeiqV1ZylTIaU7vuhvuSuCPJ
	 wU+VHnceUE36PNhEgf5VjbYTmpr9NpiooMwqPJSuwdsFxGI6PkpQ8XCA2yIAzg+U9RW+5
	 nZAGY7AItypSoSrYTsDi+IAYNQ1xqn5bTLoSh9c6Q9A/+FOfGnTERFbosSTdVT8/MHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZTjvcDX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12356606A6BA;
	Sun, 29 Nov 2026 09:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZTjvcDX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46A041F0092F;
	Sun, 29 Nov 2026 09:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795943124;
	bh=1ZZMp7x58TBMSv3MPvXYfbJ+jiK1BkwGc7zY3/tHGUU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IZTjvcDXSwygfUsbKIWyF7MgQgNPzncyYas5dCLBXrcIV+gBTAt0I9CdMYwgIKR6Q
	 2yesi6bDpoEXJoxEDwxVH9aYXSb5fL4I9W2J6zt2v1FnorDrCloJhZr+wpLI9AmnVx
	 tXSI4x7EOP75IGTUkYmN4x/BQq3jAbjjmV5v7QKsv+rod9iEmGfzEznZXhR8MeD77v
	 wfB6PwS6tXJq54GOJEqDRCZMYS2Mg8z5W/tQIWhk1qdJZSaCoDNrjXFRTtx2Clnt5k
	 rDc4zLeilzh1RQNuPWg9nVxe3ml3kxvJZwRPl9QBASumxqahJLi2H4kHx32fUVAaOD
	 /gw1mNfP4O9kA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 10:05:09 +0100
Subject: [PATCH 1/2] mm/filemap: avoid retrying faults on uffd-wp markers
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
Message-Id: <20261129-filemap_fixes-v1-1-1546675e3c97@kernel.org>
References: <20261129-filemap_fixes-v1-0-1546675e3c97@kernel.org>
In-Reply-To: <20261129-filemap_fixes-v1-0-1546675e3c97@kernel.org>
To: "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>, 
 Ying Huang <huang.ying.caritas@gmail.com>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 ZhangPeng <zhangpeng362@huawei.com>, Hannes Reinecke <hare@suse.de>, 
 Christian Brauner <brauner@kernel.org>, 
 Luis Chamberlain <mcgrof@kernel.org>, John Garry <john.garry@linux.dev>, 
 Zhang Yi <yi.zhang@huawei.com>, Baokun Li <libaokun1@huawei.com>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, Theodore Ts'o <tytso@mit.edu>
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2566; i=david@kernel.org;
 h=from:subject:message-id; bh=vDUvn+7XCLhNMJLm4eCkOiJtLxgJvz+v5Eb2QV8X2t8=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5X516kxh3g4tJNSD+/S/hbxfdzCYIcFvkFCZdf3np0
 Pnjyff1O0pZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZjIHWeG/0nX/3jYLhWW+DRr
 hvTbtTx1RlnOkt7h8QKlqSvispZWtzD8L74+Z//nze0zczTck+ey6z04WiA48+KF1sjcbnVL358
 GbAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

filemap_fault_recheck_pte_none() avoids unnecessary major faults in
mlocked mappings by checking whether an apparently empty PTE was only
temporarily cleared. If the PTE is no longer empty, it returns
VM_FAULT_NOPAGE to retry the fault before populating the page cache.

However, filemap_fault() can also be reached with an uffd-wp marker in
vmf->orig_pte. If the page is absent from the page cache, the recheck
treats the nonempty marker as a reason to retry, but the marker remains
unchanged.

Consequently, the fault repeats indefinitely.

This can be reproduced by mapping a fresh sparse regular file, applying
mlock2(MLOCK_ONFAULT), registering for async uffd-wp and write-protecting
the unpopulated mapping. A read from the mapping then fails to complete.

Let's fix it by checking pte_present() instead, allowing marker faults to
populate the page cache while still detecting temporarily cleared
mappings, including NUMA hinting PTEs, and by renaming the helper
accordingly.

This has low urgency, as it requires the unusual combination of
MLOCK_ONFAULT and async uffd-wp.

Fixes: 58f327f2ce80 ("filemap: avoid unnecessary major faults in filemap_fault()")
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/filemap.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 5f8c180d6124d..cc547063695ec 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -3513,7 +3513,7 @@ static struct file *do_async_mmap_readahead(struct vm_fault *vmf,
 	return fpin;
 }
 
-static vm_fault_t filemap_fault_recheck_pte_none(struct vm_fault *vmf)
+static vm_fault_t filemap_fault_recheck_pte_present(struct vm_fault *vmf)
 {
 	struct vm_area_struct *vma = vmf->vma;
 	vm_fault_t ret = 0;
@@ -3544,11 +3544,11 @@ static vm_fault_t filemap_fault_recheck_pte_none(struct vm_fault *vmf)
 	if (unlikely(!ptep))
 		return VM_FAULT_NOPAGE;
 
-	if (unlikely(!pte_none(ptep_get_lockless(ptep)))) {
+	if (unlikely(pte_present(ptep_get_lockless(ptep)))) {
 		ret = VM_FAULT_NOPAGE;
 	} else {
 		spin_lock(vmf->ptl);
-		if (unlikely(!pte_none(ptep_get(ptep))))
+		if (unlikely(pte_present(ptep_get(ptep))))
 			ret = VM_FAULT_NOPAGE;
 		spin_unlock(vmf->ptl);
 	}
@@ -3613,7 +3613,7 @@ vm_fault_t filemap_fault(struct vm_fault *vmf)
 			mapping_locked = true;
 		}
 	} else {
-		ret = filemap_fault_recheck_pte_none(vmf);
+		ret = filemap_fault_recheck_pte_present(vmf);
 		if (unlikely(ret))
 			return ret;
 

-- 
2.56.1

