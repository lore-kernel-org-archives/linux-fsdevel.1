Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106927;
	b=UvZqZSdTaXeZKVzRPm/E++RcBCRHLRIGLWz/Ey6WyFEokL3csM9Y9f/V1UBzs9fJCYB8
	 Ncus0sDZ1OQo59fZGZA7rwZaAmRJzx5IUkC7LSWmqWLBHytIBpHWKVScVa6r4sGWgKnnp
	 /1qd8w6jgp0uWQf5OiBGJjw7EQORIA305Z1YgX2MzEynCxfgDSkjMksJoVeXEbj4FVJgC
	 En2M2KFgrYx4jL6Pl4or8qvVa3IwSn3Hy6QMOhdNfeidIwMewafdlDyhLEwfLyjAxcMcc
	 wn+M6EhnLHCryz8G5fGhziOm0t6p+jIZLb3RygvZf5VICsgDV/nfyt6OkkSC3acEYfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106927;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=7e2eGreItRepx5U042SpN8+FRQnhUwOBurDhZ0MAGtE=;
	b=pY4zsQwsO7z5IZXuoDGEly8FdOWm/4xHfE4BlpJFM+afZmQwyoVY10BqVqqjzZZmaEM2
	 snzCjcY8IWRge6IFWCRtHYvAuubBrzkB4Ws9OgpGUZHG7xiUmDe2fMnFIqemhml35uN8f
	 PMdmTLa85K38VtDeeXTEEvoHQfGfTB3jy0h31zT1zfOvExFugndz8vjTpCfKjuh/VI8gO
	 rTdIpCS3+2kK/VizZQELoSDSik8WeV1Nin4bVVo2wqmezN8kD72HNEms8YtD+WTqZkENJ
	 WApG5+t8AuZ4nDmLqJMTrbLBY3WggO+tqy9j0LhT/oeYTvg5ub9gZ2RckpZ6CpeDW+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FELDvNez;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBA8606A31A;
	Thu, 24 Dec 2026 10:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BBA8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FELDvNez
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=7e2eGreItRepx5U042SpN8+FRQnhUwOBurDhZ0MAGtE=;
	b=FELDvNezYd+/jmMYWa54twL9NqVEo13moYXdVRBm4uv4cskvBrSjIRxCKnh4eh
	ywpEUhMG/Dgc5K9zbr+RnvhMc+f6/PAvgahthw81Lg8LJvLsa5oDXC0MkiGfHras
	lTbN6M6xg3mJUW77bfT0lcvAQDQlCCGTMEwjztykkMSPY=
Received: from [IPV6:2409:8950:7a7:782:9437:502e:b44c:ad9a] (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3v1Ab7yxrs0JxSA--.36190S2;
	Thu, 24 Dec 2026 18:08:28 +0800 (CST)
Message-ID: <086d5c79-3d5f-4558-b25c-9899d7ff77e9@163.com>
Date: Thu, 24 Dec 2026 18:08:27 +0800
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] ntfs: validate index END entries and node VCNs
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261223175905.94064-1-zhuruofan.zrf@alibaba-inc.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261223175905.94064-1-zhuruofan.zrf@alibaba-inc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3v1Ab7yxrs0JxSA--.36190S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZrWDWryxWFyfCF47Zw4rGrg_yoWruF1Dpa
	y7Jr9akayUtr1a9rn3tayDtF1rCw4rKrZrK3yUG3Wftas7tF1IyFy0vw1YgryftrWfC34U
	tF45KrZ8uayUZ37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRSAprUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hzos2ss7xzkYwAA3e



在 2026/12/24 01:59, Ruofan Zhu 写道:
> Malformed index entries can have the INDEX_ENTRY_END flag without
> INDEX_ENTRY_NODE, or lack a valid child VCN.  Index validation breaks
> out as soon as it sees an END entry, and the removal and reparent paths
> then read or write a VCN through such entries, which can read or
> overwrite adjacent index record bytes.
> 
> Require END entries in internal index blocks to carry a child pointer,
> and validate the node flag and VCN before using an entry as a node in
> ntfs_ih_reparent_end() and ntfs_index_rm_node().
> 
> Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
> 
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
> ---
>   fs/ntfs/index.c | 36 +++++++++++++++++++++++++++++++++++-
>   1 file changed, 35 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
> index f80cd42..98916dd 100644
> --- a/fs/ntfs/index.c
> +++ b/fs/ntfs/index.c
> @@ -303,6 +303,21 @@ static int ntfs_index_entry_vcn_inconsistent(const struct ntfs_volume *vol,
>   	return 0;
>   }
>   
> +static int ntfs_ie_vcn_check(struct ntfs_index_context *icx,
> +			     struct index_entry *ie)
> +{
> +	if (!(ie->flags & INDEX_ENTRY_NODE)) {
> +		ntfs_error(icx->idx_ni->vol->sb,
> +			   "Index entry has no node flag in inode %llu.",
> +			   (unsigned long long)icx->idx_ni->mft_no);
> +		return -EIO;
> +	}
> +
> +	return ntfs_index_entry_vcn_inconsistent(icx->idx_ni->vol, ie,
> +						icx->vcn_size_bits,
> +						icx->idx_ni->mft_no);
> +}
> +
>   static struct index_entry *ntfs_ie_get_first(struct index_header *ih)
>   {
>   	return (struct index_entry *)((u8 *)ih + le32_to_cpu(ih->entries_offset));
> @@ -404,8 +419,16 @@ int ntfs_index_entries_inconsistent(const struct ntfs_volume *vol,
>   						      vcn_size_bits, inum))
>   			return -EIO;
>   
> -		if (ntfs_ie_end(ie))
> +		if (ntfs_ie_end(ie)) {
> +			if ((ih->flags & NODE_MASK) == INDEX_NODE &&
> +			    !(ie->flags & INDEX_ENTRY_NODE)) {
> +				ntfs_error(vol->sb,
> +					   "Index end entry without node flag in inode %llu.",
> +					   (unsigned long long)inum);
> +				return -EIO;
> +			}
>   			break;
> +		}

Hi Ruofan,
    Thanks for the patch.
This runs when a block is read, so the removal and reparent paths no longer
see an END entry of this kind. The same shape in a separator entry is not
covered: an INDEX_NODE block with a separator that lacks INDEX_ENTRY_NODE
still passes, and the paths that need a VCN take the last eight bytes of the
entry, which for such an entry is part of its key; ntfs_ib_cut_tail() does
this without any check. Checking the node flag against the header for every
entry in this loop would cover that too:

	if (!!(ie->flags & INDEX_ENTRY_NODE) !=
	    ((ih->flags & NODE_MASK) == INDEX_NODE)) {
		ntfs_error(vol->sb,
			   "Index entry node flag does not match the index header in inode 
%llu.",
			   (unsigned long long)inum);
		return -EIO;
	}

fs/ntfs3/index.c does the same in index_hdr_check(). With this in place
ntfs_ie_vcn_check() and the three places that call it could go, because
ntfs_index_rm() only calls ntfs_index_rm_node() for an entry that has the
node flag, and every entry the removal paths use has passed this test
when the block was read.

    I ran this on top of your patch with KASAN kernels: a 1000-file 
directory
(create, rename, delete all) behaves the same, and a block with a separator
that lacks the node flag is now rejected when it is read, instead of only
when the entry in front of it is deleted.

    What do you think? Looking forward to your opinion.

Thanks,
Baolin.

>   
>   		if (!ie->key_length)
>   			return -EIO;
> @@ -1965,6 +1988,8 @@ static int ntfs_ih_reparent_end(struct ntfs_index_context *icx, struct index_hea
>   	ie_prev = ntfs_ie_prev(ih, ie);
>   	if (!ie_prev)
>   		return -EIO;
> +	if (ntfs_ie_vcn_check(icx, ie) || ntfs_ie_vcn_check(icx, ie_prev))
> +		return -EIO;
>   	ntfs_ie_set_vcn(ie, ntfs_ie_get_vcn(ie_prev));
>   
>   	return ntfs_ih_takeout(icx, ih, ie_prev, ib);
> @@ -2035,6 +2060,11 @@ static int ntfs_index_rm_node(struct ntfs_index_context *icx)
>   
>   	ntfs_debug("Entering\n");
>   
> +	if (ntfs_ie_vcn_check(icx, entry)) {
> +		ret = -EIO;
> +		goto out;
> +	}
> +
>   	if (!icx->ia_ni) {
>   		icx->ia_ni = ntfs_ia_open(icx, icx->idx_ni);
>   		if (!icx->ia_ni)
> @@ -2049,6 +2079,10 @@ static int ntfs_index_rm_node(struct ntfs_index_context *icx)
>   	entry_pos = icx->parent_pos[icx->pindex]++;
>   	pindex = icx->pindex;
>   descend:
> +	if (ntfs_ie_vcn_check(icx, ie_succ)) {
> +		ret = -EIO;
> +		goto out;
> +	}
>   	vcn = ntfs_ie_get_vcn(ie_succ);
>   	ret = ntfs_ib_read(icx, vcn, ib);
>   	if (ret)

