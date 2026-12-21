Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818816;
	b=kY6TdIKnJpSCQipoQOQaErIHHaKaL25ZiGW7q4FZg+QY506F4fNVM3ALuPBqreu/kM9T
	 DZ3jbCIX49KuUxyM58RxPOh7ANf+CVVAYEq4GoKfqhWK/g+DhsYhr6DAiR+y4aH8k2pQR
	 4mN6PWzFCywUeZmy2OMCIUNQuAAGJFjzwpjZYWYj1TpvcKBdTfqbmkqNB8e0+OK4WLWU4
	 QQSGjV4yBkSNHUKglV+Q2nBpqAq8/C4UTf/63Jdd7LMVyZyptyhq93IAXAPT9NXYSO0Uq
	 c3Gr5EG7Jrec9vCpYc2KWATngmqZV4Cl302e0pIHx6EWpg6WDaX629pCzPUbqWEfJkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818816;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:From:User-Agent:
	 MIME-Version:To:CC:Subject:References:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=VzggEmTMKaNWsLJJ4theq2/ygqcsXI4/j3WgYj8w6J8=;
	b=fg/y6gTD63gEh2f7WbNKwui8+s64vPIzpvvODH8H0RJHJUCLcryeBeUsJ0mWQ1hx5ZkK
	 kxqQLYQEkcsjkcY2uuuWYcJiZn2ei+PDjmHWiOkEweFlGbe3mNOM9xnG/Pt3+1nnM+i3j
	 vDKuEjB5iZfBBUMkRmdSVR44p3nflCDSzWSsAwKYPjRfYqlVez2ezrzvIl5rMMNSOBIsb
	 nZkhPqkzc83qj+mk1ynugIQu3HoOI9cMGGVjHCq8SuPVtgyp0E8JTddjTVXtO3CcoUZsE
	 HVKw3wBg+UykTutSmr+UJ7SxZh19aiflMlhB74CVLuj8ju9z+xy0NVpLdJ/CR53FhDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=ckF09ChF;
	arc=none smtp.remote-ip=117.135.210.7
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A81C606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 02:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A81C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=ckF09ChF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=Message-ID:Date:From:MIME-Version:To:Subject:
	Content-Type; bh=VzggEmTMKaNWsLJJ4theq2/ygqcsXI4/j3WgYj8w6J8=;
	b=ckF09ChFxXjJvq0oId8R+Pjb1Tyo4/8ppYvcTJEZF6l4sJlW8lEU1RUSa6OU1j
	e4gr+QLzc9nM3j5/oN6WDxIrQUEzMAht1UUHp4xh5kr4Z6Ck+1TjzU6vMT8RZDlO
	mODP/tiNxaKAOd/iml31bemF2q7R4FXfLFvw1eRYZoehg=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PikvCgDXDwOViShr+BcOFw--.21497S2;
	Mon, 21 Dec 2026 10:06:14 +0800 (CST)
Message-ID: <6B288976.7020009@126.com>
Date: Mon, 21 Dec 2026 10:05:42 +0800
From: Hongling Zeng <zhongling0719@126.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:31.0) Gecko/20100101 Thunderbird/31.2.0
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: liubaolin <liubaolin12138@163.com>, 
 Hongling Zeng <zenghongling@kylinos.cn>,
 linkinjeon@kernel.org, hyc.lee@gmail.com
CC: ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
 liubaolin@kylinos.cn
Subject: Re: [PATCH v10 3/6] ntfs: update the in-memory sizes under the size
 lock
References: <20261218080422.2282795-1-zenghongling@kylinos.cn> <20261218080422.2282795-4-zenghongling@kylinos.cn> <1373125d-0080-471b-985a-d9399f3baba7@163.com>
In-Reply-To: <1373125d-0080-471b-985a-d9399f3baba7@163.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PikvCgDXDwOViShr+BcOFw--.21497S2
X-Coremail-Antispam: 1Uf129KBjvAXoWfXw1DXFW5Aw4xZw43ZF4xWFg_yoW8uF18Wo
	WSyF43uw4kWFyYyrW0kw1DXr9ru3yDG3y5JrZ5ZrsrCFnIgw4j9347Ww1rWrWfGa45KF12
	gF1xtFykCFW7tFyfn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUsBT5UUUUU
X-CM-SenderInfo: x2kr0wpolqwiqxrzqiyswou0bp/xtbBrxZsPWsoiZY3TQAA3O


在 2026年12月18日 20:49, liubaolin 写道:
>
>
> 在 2026/12/18 16:04, Hongling Zeng 写道:
>> The runtime mutation paths update data_size, initialized_size and
>> allocated_size without size_lock, racing with the readers that use the
>> lock to obtain a coherent snapshot.
>>
>> Protect the shrink and expand tails, make-resident and resident-resize
>> paths, insert/collapse range, KEEP_SIZE rollback, internal initialized
>> size updates, preallocation trimming, the index root reparent, the
>> compressed size recalculation, and the writers in
>> ntfs_attr_set_data_size() and ntfs_new_attr_flags().  Group assignments
>> that form one logical size-state update into the same critical section
>> where possible.
>>
>> The attribute record updates and the record dirtying stay outside the
>> lock; they are serialized by the mft record lock.  The checks that 
>> gate a
>> few of the stores, such as the bounds of ntfs_attr_set_data_size(), also
>> read the fields without the lock: they run under the same record lock,
>> which already serializes them against the other writers, so size_lock is
>> still only needed to publish the new value to readers.  The inode load,
>> creation and eviction paths are unchanged, because the inode is not
>> concurrently visible there.  All the paths here are already serialized
>> against one another by the inode lock or the relevant MFT record lock;
>> size_lock only publishes the result to readers.
>>
>> LOCKING PROTOCOL:
>> - size_lock protects: data_size, initialized_size, allocated_size,
>>    itype.compressed.size (allocated size for compressed files)
>> - itype.compressed.block_size, block_size_bits, block_clusters are NOT
>>    protected by size_lock (reader and writer access patterns confirmed)
>>
>> Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
>> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
>> Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
>> ---
>>   fs/ntfs/attrib.c | 79 +++++++++++++++++++++++++++++++++++++-----------
>>   fs/ntfs/ea.c     |  3 ++
>>   fs/ntfs/file.c   |  3 ++
>>   fs/ntfs/index.c  |  5 +++
>>   fs/ntfs/inode.c  | 38 +++++++++++++++++------
>>   5 files changed, 101 insertions(+), 27 deletions(-)
>>
>> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
>> index ced5665ccc0f..5d161f48c686 100644
>> --- a/fs/ntfs/attrib.c
>> +++ b/fs/ntfs/attrib.c
>> @@ -2436,6 +2436,7 @@ int ntfs_attr_set_initialized_size(struct 
>> ntfs_inode *ni, loff_t new_size)
>>       struct ntfs_attr_search_ctx *ctx;
>>       struct ntfs_inode *base_ni = ntfs_base_inode(ni);
>>       int err = 0;
>> +    unsigned long flags;
>>         if (!NInoNonResident(ni))
>>           return -EINVAL;
>> @@ -2450,7 +2451,9 @@ int ntfs_attr_set_initialized_size(struct 
>> ntfs_inode *ni, loff_t new_size)
>>           goto out_ctx;
>>         ctx->attr->data.non_resident.initialized_size = 
>> cpu_to_le64(new_size);
>> +    write_lock_irqsave(&ni->size_lock, flags);
>>       ni->initialized_size = new_size;
>> +    write_unlock_irqrestore(&ni->size_lock, flags);
>>       mark_mft_record_dirty(ctx->ntfs_ino);
>>   out_ctx:
>>       ntfs_attr_put_search_ctx(ctx);
>> @@ -2468,6 +2471,7 @@ int ntfs_attr_set_data_size(struct ntfs_inode 
>> *ni, loff_t new_size)
>>   {
>>       struct ntfs_attr_search_ctx *ctx;
>>       struct ntfs_inode *base_ni = ntfs_base_inode(ni);
>> +    unsigned long flags;
>>       int err = 0;
>>         if (!NInoNonResident(ni) || new_size < ni->initialized_size ||
>> @@ -2484,7 +2488,9 @@ int ntfs_attr_set_data_size(struct ntfs_inode 
>> *ni, loff_t new_size)
>>           goto out_ctx;
>>         ctx->attr->data.non_resident.data_size = cpu_to_le64(new_size);
>> +    write_lock_irqsave(&ni->size_lock, flags);
>>       ni->data_size = new_size;
>> +    write_unlock_irqrestore(&ni->size_lock, flags);
>>       /* Update data size in the index. */
>>       if (ni->type == AT_DATA && ni->name == AT_UNNAMED)
>>           NInoSetFileNameDirty(ni);
>> @@ -3776,6 +3782,7 @@ static int ntfs_attr_update_meta(struct 
>> attr_record *a, struct ntfs_inode *ni,
>>           struct ntfs_inode *locked_ni, bool defer_attrlist)
>>   {
>>       int sparse, err = 0;
>> +    unsigned long flags;
>>       struct ntfs_inode *base_ni;
>>       struct super_block *sb = ni->vol->sb;
>>   @@ -3881,7 +3888,9 @@ static int ntfs_attr_update_meta(struct 
>> attr_record *a, struct ntfs_inode *ni,
>>               goto out;
>>           }
>>   +        write_lock_irqsave(&ni->size_lock, flags);
>>           ni->itype.compressed.size = new_compr_size;
>> +        write_unlock_irqrestore(&ni->size_lock, flags);
>>           a->data.non_resident.compressed_size = 
>> cpu_to_le64(new_compr_size);
>>       }
>>   @@ -4341,6 +4350,7 @@ static int ntfs_attr_make_resident(struct 
>> ntfs_inode *ni, struct ntfs_attr_searc
>>       struct attr_record *a = ctx->attr;
>>       int name_ofs, val_ofs, err;
>>       s64 arec_size, freed;
>> +    unsigned long flags;
>>         ntfs_debug("Entering for inode 0x%llx, attr 0x%x.\n",
>>               (unsigned long long)ni->mft_no, ni->type);
>> @@ -4446,8 +4456,10 @@ static int ntfs_attr_make_resident(struct 
>> ntfs_inode *ni, struct ntfs_attr_searc
>>       ni->flags &= ~FILE_ATTR_SPARSE_FILE;
>>       NInoClearEncrypted(ni);
>>       ni->flags &= ~FILE_ATTR_ENCRYPTED;
>> +    write_lock_irqsave(&ni->size_lock, flags);
>>       ni->initialized_size = ni->data_size;
>>       ni->allocated_size = ni->itype.compressed.size = (ni->data_size 
>> + 7) & ~7;
>> +    write_unlock_irqrestore(&ni->size_lock, flags);
>>       ni->itype.compressed.block_size = 0;
>>       ni->itype.compressed.block_size_bits = 
>> ni->itype.compressed.block_clusters = 0;
>>       return 0;
>> @@ -4471,6 +4483,10 @@ static int 
>> ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
>>       s64 first_free_vcn;
>>       s64 nr_freed_clusters;
>>       int err;
>> +    unsigned long flags;
>> +    s64 allocated_size, blocks;
>> +    bool update_data, update_initialized;
>> +    bool compressed, set_blocks;
>>       struct ntfs_inode *base_ni;
>>       bool runlist_locked = locked_ni == ni;
>>   @@ -4541,14 +4557,18 @@ static int 
>> ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
>>        * above the data size to keep preallocated clusters, so never 
>> raise
>>        * them.
>>        */
>> -    if (newsize < ni->data_size) {
>> +    write_lock_irqsave(&ni->size_lock, flags);
>> +    update_data = newsize < ni->data_size;
>> +    update_initialized = newsize < ni->initialized_size;
>> +    if (update_data)
>>           ni->data_size = newsize;
>> -        ctx->attr->data.non_resident.data_size = cpu_to_le64(newsize);
>> -    }
>> -    if (newsize < ni->initialized_size) {
>> +    if (update_initialized)
>>           ni->initialized_size = newsize;
>> +    write_unlock_irqrestore(&ni->size_lock, flags);
>> +    if (update_data)
>> +        ctx->attr->data.non_resident.data_size = cpu_to_le64(newsize);
>> +    if (update_initialized)
>>           ctx->attr->data.non_resident.initialized_size = 
>> cpu_to_le64(newsize);
>> -    }
>>       mark_mft_record_dirty(ctx->ntfs_ino);
>>       ntfs_attr_put_search_ctx(ctx);
>>   @@ -4616,16 +4636,21 @@ static int 
>> ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
>>           }
>>             /* Prepare to mapping pairs update. */
>> -        ni->allocated_size = ntfs_cluster_to_bytes(vol, 
>> first_free_vcn);
>> -
>> -        if (NInoSparse(ni) || NInoCompressed(ni)) {
>> -            if (nr_freed_clusters) {
>> -                ni->itype.compressed.size -=
>> -                    ntfs_cluster_to_bytes(vol, nr_freed_clusters);
>> -                VFS_I(base_ni)->i_blocks = ni->itype.compressed.size 
>> >> 9;
>> -            }
>> -        } else
>> -            VFS_I(base_ni)->i_blocks = ni->allocated_size >> 9;
>> +        allocated_size = ntfs_cluster_to_bytes(vol, first_free_vcn);
>> +        compressed = NInoSparse(ni) || NInoCompressed(ni);
>> +        set_blocks = !compressed || nr_freed_clusters;
>> +        write_lock_irqsave(&ni->size_lock, flags);
>> +        ni->allocated_size = allocated_size;
>> +        if (compressed && nr_freed_clusters) {
>> +            ni->itype.compressed.size -=
>> +                ntfs_cluster_to_bytes(vol, nr_freed_clusters);
>> +            blocks = ni->itype.compressed.size;
>> +        } else {
>> +            blocks = allocated_size;
>> +        }
>> +        write_unlock_irqrestore(&ni->size_lock, flags);
>> +        if (set_blocks)
>> +            VFS_I(base_ni)->i_blocks = blocks >> 9;
>>             /* Write mapping pairs for new runlist. */
>>           err = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
>> @@ -4904,7 +4929,9 @@ static int ntfs_non_resident_attr_expand(struct 
>> ntfs_inode *ni, const s64 newsiz
>>           }
>>             /* Prepare to mapping pairs update. */
>> +        write_lock_irqsave(&ni->size_lock, flags);
>>           ni->allocated_size = ntfs_cluster_to_bytes(vol, 
>> first_free_vcn);
>> +        write_unlock_irqrestore(&ni->size_lock, flags);
>>           if (ni->type == AT_ATTRIBUTE_LIST && !runlist_locked) {
>>               /*
>>                * Making room for the list's mapping pairs can resize
>> @@ -4950,7 +4977,9 @@ static int ntfs_non_resident_attr_expand(struct 
>> ntfs_inode *ni, const s64 newsiz
>>       }
>>         /* Update data size. */
>> +    write_lock_irqsave(&ni->size_lock, flags);
>>       ni->data_size = newsize;
>> +    write_unlock_irqrestore(&ni->size_lock, flags);
>>       ctx->attr->data.non_resident.data_size = cpu_to_le64(newsize);
>>       /* Update data size in the index. */
>>       if (ni->type == AT_DATA && ni->name == AT_UNNAMED)
>> @@ -4996,7 +5025,9 @@ static int ntfs_non_resident_attr_expand(struct 
>> ntfs_inode *ni, const s64 newsiz
>>               ntfs_error(sb, "Failed to restore old mapping pairs");
>>             if (NInoSparse(ni) || NInoCompressed(ni)) {
>> -            ni->itype.compressed.size = org_compressed_size;
>> +            write_lock_irqsave(&ni->size_lock, flags);
>> +            ni->itype.compressed.size = org_compressed_size;
>> +            write_unlock_irqrestore(&ni->size_lock, flags);
>>               VFS_I(base_ni)->i_blocks = ni->itype.compressed.size >> 9;
>>           } else
>>               VFS_I(base_ni)->i_blocks = ni->allocated_size >> 9;
>> @@ -5032,6 +5063,7 @@ static int ntfs_resident_attr_resize(struct 
>> ntfs_inode *attr_ni, const s64 newsi
>>       struct ntfs_volume *vol = attr_ni->vol;
>>       struct super_block *sb = vol->sb;
>>       int err = -EIO;
>> +    unsigned long flags;
>>       struct ntfs_inode *base_ni, *ext_ni = NULL;
>>     attr_resize_again:
>> @@ -5080,10 +5112,12 @@ static int ntfs_resident_attr_resize(struct 
>> ntfs_inode *attr_ni, const s64 newsi
>>                       newsize);
>>           if (!err) {
>>               /* Update attribute size everywhere. */
>> +            write_lock_irqsave(&attr_ni->size_lock, flags);
>>               attr_ni->data_size = attr_ni->initialized_size = newsize;
>>               attr_ni->allocated_size = (newsize + 7) & ~7;
>>               if (NInoCompressed(attr_ni) || NInoSparse(attr_ni))
>>                   attr_ni->itype.compressed.size = 
>> attr_ni->allocated_size;
>> +            write_unlock_irqrestore(&attr_ni->size_lock, flags);
>>               if (attr_ni->type == AT_DATA && attr_ni->name == 
>> AT_UNNAMED)
>>                   NInoSetFileNameDirty(attr_ni);
>>               goto resize_done;
>> @@ -5886,6 +5920,7 @@ int ntfs_non_resident_attr_insert_range(struct 
>> ntfs_inode *ni, s64 start_vcn, s6
>>       struct ntfs_inode *base_ni = ntfs_base_inode(ni);
>>       struct ntfs_volume *vol = ni->vol;
>>       struct ntfs_attr_search_ctx *ctx;
>> +    unsigned long flags;
>>       int ret;
>>         if (ni->type != AT_DATA)
>> @@ -5902,10 +5937,12 @@ int 
>> ntfs_non_resident_attr_insert_range(struct ntfs_inode *ni, s64 
>> start_vcn, s6
>>           return ret;
>>       }
>>   +    write_lock_irqsave(&ni->size_lock, flags);
>>       ni->allocated_size += ntfs_cluster_to_bytes(vol, len);
>>       ni->data_size += ntfs_cluster_to_bytes(vol, len);
>>       if (ntfs_cluster_to_bytes(vol, start_vcn) < ni->initialized_size)
>>           ni->initialized_size += ntfs_cluster_to_bytes(vol, len);
>> +    write_unlock_irqrestore(&ni->size_lock, flags);
>>       ret = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
>>       up_write(&ni->runlist.lock);
>>       if (ret)
>> @@ -5943,6 +5980,8 @@ int 
>> ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 
>> start_vcn,
>>       int dst_cnt;
>>       int ret;
>>       size_t new_rl_cnt;
>> +    unsigned long flags;
>> +    s64 allocated_size;
>>         if (ni->type != AT_DATA)
>>           return -EOPNOTSUPP;
>> @@ -5976,6 +6015,7 @@ int 
>> ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 
>> start_vcn,
>>       ni->runlist.rl = rl;
>>       ni->runlist.count = new_rl_cnt;
>>   +    write_lock_irqsave(&ni->size_lock, flags);
>>       ni->allocated_size -= ntfs_cluster_to_bytes(vol, len);
>>       if (ni->data_size > ntfs_cluster_to_bytes(vol, start_vcn)) {
>>           if (ni->data_size > ntfs_cluster_to_bytes(vol, (start_vcn + 
>> len)))
>> @@ -5990,8 +6030,10 @@ int 
>> ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 
>> start_vcn,
>>           else
>>               ni->initialized_size = ntfs_cluster_to_bytes(vol, 
>> start_vcn);
>>       }
>> +    allocated_size = ni->allocated_size;
>> +    write_unlock_irqrestore(&ni->size_lock, flags);
>>   -    if (ni->allocated_size > 0) {
>> +    if (allocated_size > 0) {
>>           ret = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
>>           if (ret) {
>>               up_write(&ni->runlist.lock);
>> @@ -6101,6 +6143,7 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, 
>> loff_t start, loff_t byte_len, bo
>>       int err = 0;
>>       struct runlist_element *rl;
>>       bool balloc;
>> +    unsigned long flags;
>>         if (ni->type != AT_DATA)
>>           return -EINVAL;
>> @@ -6148,7 +6191,9 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, 
>> loff_t start, loff_t byte_len, bo
>>                   err = -EIO;
>>                   goto out_unmap;
>>               }
>> +            write_lock_irqsave(&ni->size_lock, flags);
>>               ni->data_size = old_data_size;
>> +            write_unlock_irqrestore(&ni->size_lock, flags);
>>               i_size_write(VFS_I(ni), old_data_size);
>>               if (NInoNonResident(ni))
>>                   ctx->attr->data.non_resident.data_size =
>> diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
>> index 63c705a01df9..121eedc6a8c3 100644
>> --- a/fs/ntfs/ea.c
>> +++ b/fs/ntfs/ea.c
>> @@ -679,6 +679,7 @@ static int ntfs_new_attr_flags(struct ntfs_inode 
>> *ni, __le32 fattr)
>>       __le16 new_aflags;
>>       u16 old_name_ofs, old_mp_ofs;
>>       int mp_size, mp_ofs, name_ofs, old_arec_size, arec_size, err;
>> +    unsigned long flags;
>>         m = map_mft_record(ni);
>>       if (IS_ERR(m))
>> @@ -838,7 +839,9 @@ static int ntfs_new_attr_flags(struct ntfs_inode 
>> *ni, __le32 fattr)
>>           if (new_aflags & ATTR_IS_COMPRESSED || ni->vol->major_ver < 3)
>>               a->data.non_resident.compression_unit = 4;
>>           a->data.non_resident.compressed_size = 0;
>> +        write_lock_irqsave(&ni->size_lock, flags);
>>           ni->itype.compressed.size = 0;
>> +        write_unlock_irqrestore(&ni->size_lock, flags);
>>           if (a->data.non_resident.compression_unit) {
>>               ni->itype.compressed.block_size = 1U <<
>>                   (a->data.non_resident.compression_unit +
>> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
>> index 5a041108cecf..8b948b946f61 100644
>> --- a/fs/ntfs/file.c
>> +++ b/fs/ntfs/file.c
>> @@ -95,6 +95,7 @@ static int ntfs_trim_prealloc(struct inode *vi)
>>       s64 vcn_ds, vcn_tr;
>>       ssize_t rc;
>>       int err = 0;
>> +    unsigned long flags;
>>         inode_lock(vi);
>>       mutex_lock(&mrec_ni->mrec_lock);
>> @@ -121,7 +122,9 @@ static int ntfs_trim_prealloc(struct inode *vi)
>>               ni->runlist.rl = NULL;
>>               ntfs_error(vol->sb, "Preallocated block rollback failed");
>>           } else {
>> +            write_lock_irqsave(&ni->size_lock, flags);
>>               ni->allocated_size = ntfs_cluster_to_bytes(vol, vcn_tr);
>> +            write_unlock_irqrestore(&ni->size_lock, flags);
>>               err = ntfs_attr_update_mapping_pairs_locked(
>>                       ni, 0, ni);
>>               if (err)
>> diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
>> index f80cd42ed0d1..39e669b390e9 100644
>> --- a/fs/ntfs/index.c
>> +++ b/fs/ntfs/index.c
>> @@ -1376,6 +1376,7 @@ static int ntfs_ir_reparent(struct 
>> ntfs_index_context *icx)
>>       u32 old_value_length;
>>       int ix_root_size;
>>       int ret = 0;
>> +    unsigned long flags;
>>         ntfs_debug("Entering\n");
>>   @@ -1431,9 +1432,11 @@ static int ntfs_ir_reparent(struct 
>> ntfs_index_context *icx)
>>           if (ret)
>>               goto resize_failed;
>>   +        write_lock_irqsave(&icx->idx_ni->size_lock, flags);
>>           icx->idx_ni->data_size = ix_root_size;
>>           icx->idx_ni->initialized_size = ix_root_size;
>>           icx->idx_ni->allocated_size = (ix_root_size + 7) & ~7;
>> + write_unlock_irqrestore(&icx->idx_ni->size_lock, flags);
>>           i_size_write(VFS_I(icx->idx_ni), ix_root_size);
>>       }
>>   @@ -1453,9 +1456,11 @@ static int ntfs_ir_reparent(struct 
>> ntfs_index_context *icx)
>>           if (ret)
>>               goto resize_failed;
>>   +        write_lock_irqsave(&icx->idx_ni->size_lock, flags);
>>           icx->idx_ni->data_size = ix_root_size;
>>           icx->idx_ni->initialized_size = ix_root_size;
>>           icx->idx_ni->allocated_size = (ix_root_size + 7) & ~7;
>> + write_unlock_irqrestore(&icx->idx_ni->size_lock, flags);
>>           i_size_write(VFS_I(icx->idx_ni), ix_root_size);
>>       }
>>       ntfs_ie_set_vcn(ie, new_ib_vcn);
>> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
>> index 3a8f94c3b880..f422c91e1685 100644
>> --- a/fs/ntfs/inode.c
>> +++ b/fs/ntfs/inode.c
>> @@ -3869,14 +3869,18 @@ static inline int 
>> ntfs_enlarge_attribute(struct inode *vi, s64 pos, s64 count,
>>       struct super_block *sb = vi->i_sb;
>>       unsigned long flags;
>>       s64 old_data_size;
>> +    s64 new_initialized_size = pos + count;
>> +    s64 initialized_size;
>> +    s64 data_size;
>>       int ret;
>>   -    /* Snapshot the rollback target under size_lock. */
>> +    /* Snapshot the rollback target and the bound below under 
>> size_lock. */
>>       read_lock_irqsave(&ni->size_lock, flags);
>>       old_data_size = ni->data_size;
>> +    initialized_size = ni->initialized_size;
>>       read_unlock_irqrestore(&ni->size_lock, flags);
>>   -    if (pos + count <= ni->initialized_size)
>> +    if (new_initialized_size <= initialized_size)
>>           return 0;
>>         if (NInoEncrypted(ni) && NInoNonResident(ni))
>> @@ -3885,7 +3889,7 @@ static inline int ntfs_enlarge_attribute(struct 
>> inode *vi, s64 pos, s64 count,
>>       if (NInoCompressed(ni))
>>           return -EOPNOTSUPP;
>>   -    if (pos + count > old_data_size) {
>> +    if (new_initialized_size > old_data_size) {
>>           ret = ntfs_attr_truncate(ni, pos + count);
>>           if (ret) {
>>               ntfs_debug("Failed to truncate attribute");
>> @@ -3932,25 +3936,39 @@ static inline int 
>> ntfs_enlarge_attribute(struct inode *vi, s64 pos, s64 count,
>>           }
>>       }
>>   +    /* ntfs_attr_truncate() may have updated data_size, re-read it */
>> +    read_lock_irqsave(&ni->size_lock, flags);
>> +    data_size = ni->data_size;
>> +    read_unlock_irqrestore(&ni->size_lock, flags);
>> +
>>       if (!NInoNonResident(ni)) {
>> -        if (likely(i_size_read(vi) < ni->data_size))
>> -            i_size_write(vi, ni->data_size);
>> +        if (likely(i_size_read(vi) < data_size))
>> +            i_size_write(vi, data_size);
>>           return 0;
>>       }
>>         /* Named streams initialize gaps after dropping the MFT 
>> record lock. */
>>       if (ntfs_inode_is_named_stream(ni)) {
>> -        if (i_size_read(vi) < ni->data_size)
>> -            i_size_write(vi, ni->data_size);
>> +        if (i_size_read(vi) < data_size)
>> +            i_size_write(vi, data_size);
>>           return 0;
>>       }
>>   -    if (pos + count > ni->initialized_size) {
>> +    /* Re-read to avoid race after possible truncate */
>> +    read_lock_irqsave(&ni->size_lock, flags);
>> +    initialized_size = ni->initialized_size;
>> +    read_unlock_irqrestore(&ni->size_lock, flags);
>> +
>> +    if (new_initialized_size > initialized_size) {
>
> Hi Hongling,
>    Thanks for the patch.
>    There is one point I would like to discuss.
>    As far as I can tell, this re-read gives the same value as the
>  snapshot at the top of the function, and the test below it is therefore
>  always true.  The ntfs_attr_truncate() above is a grow, which changes
>  allocated_size and data_size but not initialized_size, and nothing else
>  can change initialized_size in between, since the callers hold the base
>  inode'smrec_lock.  The function also returns early when pos + count is
> not above the first snapshot.
>    Could you check whether I have this right?
>    If so, I think the re-read and the test could be removed.
>    What do you think? Looking forward to your opinion.
>
> Thanks,
> Baolin.
>
Hi Baolin,

You have it right.  I drop the re-read and the test, the store stays under
size_lock.  The grow moves data_size and allocated_size only, and only an
internal attribute gets this far, under the record lock
ntfs_inode_attr_pwrite() holds across the call, so the field cannot
change.  The UML runs last week agree: what reaches here is fsetxattr()
expanding $EA, never a file write, an mmap write or O_DIRECT.  The
re-read of data_size above stays, the grow does change it.

This goes into v11, which I will send out shortly, please help to view it.

Thanks,
zenghongling
>> ctx->attr->data.non_resident.initialized_size = cpu_to_le64(pos + 
>> count);
>>           mark_mft_record_dirty(ctx->ntfs_ino);
>> +
>> +        write_lock_irqsave(&ni->size_lock, flags);
>>           ni->initialized_size = pos + count;
>> -        if (i_size_read(vi) < ni->initialized_size)
>> -            i_size_write(vi, ni->initialized_size);
>> +        write_unlock_irqrestore(&ni->size_lock, flags);
>> +
>> +        if (i_size_read(vi) < new_initialized_size)
>> +            i_size_write(vi, new_initialized_size);
>>       }
>>       return 0;
>>   }

