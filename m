Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164589;
	b=suQSo1/z6xFLG5QQFY0+t4bEUWLMt9QkYnhTH1O2tZI3J/ltg1M+IIfwB8UJkeNStczr
	 MqK4QbvsYorKVNc4nVomObPeLjVcROmOmWqaz/I1nKSLFQwKJ8qbi2Ic4yg5U5JFDCwol
	 gtvwK3KITYWYrGY+JZR3yM5MfRIfIJE4x2dUDBCJigzH4RFrm8KRQyDXO1XV1FaH6L/Ra
	 iWRfggJpQhs+cLeTWlxalM7rFihMNDZaWWqC0S86+9VU/wJabAiNlgDUkIBV8HTftaGYV
	 7o3P1oYxUDDWTKHEA0GzU7mxPQUD63lGP5PcPXKyjPyU8U0Yg7ARZM7vFGZvkKleGiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164589;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=11Oz3TMeYuao+ftZ4//a9HLnj9iOoIR7wqE/qnzhlBs=;
	b=tI7SgEWitu7uBRH5hW9hbgBP9xvLpDin2RFafWKrbSoz+5aQWyP42q/vDY6dfA+4ZxsB
	 9fGwjFTSxJYtvKNfyGTv4PLygUTUHhBYNmZKe7r5Ln9IBOXM5E+J/suCNpg04p2mAWz5d
	 vhLsgCqLhfKIiDSfE9dBvInalrxNSqSrtSvCUolADVoU5mVgA3AaOMSQ3ECdBfMwxZFj6
	 4EfKHjyLrCk9DBOLKRcfxdP9rV0gk8qXgB62tZpQpq50zsBSGAcjPWg2CqSpBtU45FcXs
	 s8SxY3lmOaAhY8i3QX0SbGBObBjieicdb8DIW+iJ5A4xoFS7CutWh4T9hccx+vrWfkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="X/7db4Vq";
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4161E606A321;
	Fri, 25 Dec 2026 02:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4161E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=X/7db4Vq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=11Oz3TMeYuao+ftZ4//a9HLnj9iOoIR7wqE/qnzhlBs=;
	b=X/7db4Vqeyb8ohFSXP4o0LXCq+IzVflszdANC0lJeX30hOgYmeXBOc6qCyOI1B
	2KylAcstW3Bu/KXJmhUIpRZ5Z6CzyHuI+nlm+5dNpmeT046D0kI7r5FBia22mc1L
	qOjBaYuGEpPXMjVL2+wvtDi8iuOA6Q/8JV5HokS45oDEo=
Received: from [IPV6:2409:8950:6ed:703:72fe:cbf9:848d:f482] (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDXQJJQ0C1rl8UJNw--.34871S2;
	Fri, 25 Dec 2026 10:09:21 +0800 (CST)
Message-ID: <727b1507-c56c-4887-9589-1aa39e48cbc5@163.com>
Date: Fri, 25 Dec 2026 10:09:20 +0800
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
Subject: Re: [PATCH v3] ntfs: validate index entry node flags and VCN bounds
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
 Baolin Liu <liubaolin@kylinos.cn>
References: <20261224103337.68840-1-zhuruofan.zrf@alibaba-inc.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261224103337.68840-1-zhuruofan.zrf@alibaba-inc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgDXQJJQ0C1rl8UJNw--.34871S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF4kXr4rKw47Cr1xZFW3trb_yoW7JFyUpF
	9rJa98KayUAr1ayrs7KF4DKF1a9w4SgrWDtrWUKF1fKa4xtF1xJF10gryF9ryIkrWfC342
	qF4Yg34UWa1DZ37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uho7NUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6RFuOWst0FF04wAA3-



在 2026/12/24 18:33, Ruofan Zhu 写道:
> ntfs_index_entries_inconsistent() does not verify that each entry's
> INDEX_ENTRY_NODE flag matches the index header's INDEX_NODE flag.  A
> malformed internal (INDEX_NODE / LARGE_INDEX) index root or index block
> can therefore contain a separator or INDEX_ENTRY_END entry without
> INDEX_ENTRY_NODE, and a leaf block can contain entries with
> INDEX_ENTRY_NODE set.  Paths that assume every entry in an internal
> block carries a child VCN (such as ntfs_ib_cut_tail(),
> ntfs_ih_reparent_end(), and ntfs_index_rm_node()) then read or
> overwrite the trailing 8 bytes of such entries (which may belong to
> the key or entry header) as a VCN.
> 
> In addition, ntfs_index_entry_inconsistent() checks key and view-index
> data bounds against the full ie->length without accounting for the
> trailing 8-byte VCN when INDEX_ENTRY_NODE is set.  A separator entry
> whose key or data extends into its trailing VCN can have its payload
> corrupted or interpreted as a VCN, and ntfs_ie_dup_novcn() in
> ntfs_ih_takeout() strips sizeof(s64) from the entry length, leaving
> key_length or data_length exceeding the allocated entry buffer.
> 
> Enforce that every entry's INDEX_ENTRY_NODE flag matches the index
> header's NODE_MASK in ntfs_index_entries_inconsistent() before VCN
> validation and the ntfs_ie_end() break, matching fs/ntfs3's
> index_hdr_check().  Also reserve sizeof(s64) for the trailing VCN in
> ntfs_index_entry_inconsistent() when INDEX_ENTRY_NODE is set so keys
> and view-index data cannot overlap the child VCN.
> 
> Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
> Suggested-by: Baolin Liu <liubaolin@kylinos.cn>
> 
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
> ---
> Changes since v2:
> - Validate INDEX_ENTRY_NODE against ih->flags for every index entry
>    (both separator and END entries) in ntfs_index_entries_inconsistent(),
>    as suggested by Baolin Liu.
> - Drop ntfs_ie_vcn_check() and its three call sites in
>    ntfs_ih_reparent_end() and ntfs_index_rm_node(), as every entry is
>    now validated when the index root or index block is read.
> - Reserve sizeof(s64) for the trailing VCN in
>    ntfs_index_entry_inconsistent() when INDEX_ENTRY_NODE is set so keys
>    and view-index data cannot overlap the VCN or exceed the entry buffer
>    after ntfs_ie_dup_novcn().
> 
>   fs/ntfs/index.c | 20 +++++++++++++++-----
>   1 file changed, 15 insertions(+), 5 deletions(-)
> 
> diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
> index f80cd42..708ebcf 100644
> --- a/fs/ntfs/index.c
> +++ b/fs/ntfs/index.c
> @@ -34,9 +34,11 @@ static int ntfs_index_entry_inconsistent(const struct ntfs_volume *vol,
>   					 const struct index_entry *ie,
>   					 __le32 collation_rule, u64 inum)
>   {
> +	size_t vcn_size = (ie->flags & INDEX_ENTRY_NODE) ? sizeof(s64) : 0;
> +
>   	if (ie->key_length &&
> -	    ((le16_to_cpu(ie->key_length) + offsetof(struct index_entry, key)) >
> -	     le16_to_cpu(ie->length))) {
> +	    le16_to_cpu(ie->key_length) + offsetof(struct index_entry, key) +
> +	    vcn_size > le16_to_cpu(ie->length)) {
>   		ntfs_error(vol->sb, "Overflow from index entry in inode %lld\n",
>   				(long long)inum);
>   		return -EIO;
> @@ -55,9 +57,9 @@ static int ntfs_index_entry_inconsistent(const struct ntfs_volume *vol,
>   			}
>   		} else {
>   			if (ie->data.vi.data_length &&
> -			    ((le16_to_cpu(ie->data.vi.data_offset) +
> -			      le16_to_cpu(ie->data.vi.data_length)) >
> -			     le16_to_cpu(ie->length))) {
> +			    le16_to_cpu(ie->data.vi.data_offset) +
> +			    le16_to_cpu(ie->data.vi.data_length) +
> +			    vcn_size > le16_to_cpu(ie->length)) {
>   				ntfs_error(vol->sb,
>   					"Data overflow from index entry in inode %lld\n",
>   					(long long)inum);
> @@ -399,6 +401,14 @@ int ntfs_index_entries_inconsistent(const struct ntfs_volume *vol,
>   			return -EIO;
>   		}
>   
> +		if (!!(ie->flags & INDEX_ENTRY_NODE) !=
> +		    ((ih->flags & NODE_MASK) == INDEX_NODE)) {
> +			ntfs_error(vol->sb,
> +				   "Index entry node flag does not match the index header in inode %llu.",
> +				   (unsigned long long)inum);
> +			return -EIO;
> +		}
> +
>   		if ((ie->flags & INDEX_ENTRY_NODE) &&
>   		    ntfs_index_entry_vcn_inconsistent(vol, ie,
>   						      vcn_size_bits, inum))

Hi Ruofan,
    Thanks for the patch, and for doing it this way.
    I tried it on a few index shapes in QEMU. A 1000-file directory
(create, rename, delete all) behaves as before. An internal block whose
END entry or separator lacks the node flag is now rejected when the
block is read. A separator whose key runs into its own VCN is still
accepted by the current code, and the patch rejects it there as well.
The malformed blocks are hand-made, and I am fine with rejecting them:
in a node block every entry needs its last eight bytes for a child VCN.

    Looks good to me, thanks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

