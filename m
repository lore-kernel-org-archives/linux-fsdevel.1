Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711598;
	b=b1liRSAGF4KBMHMp5fzWYILpti/PG24PNDbMwgeFw2F1fxttkhTH0IiOTJrdOnNEenCX
	 A3FaQ7anjVUJpZ3ZsVt2XJafqmIkdZg0swHnhgda8pdCsK5NK0MKJkAnLyCHlgm6pIcSR
	 WyIdbJJSOVtDm+EkPfOBBovj4taiUWRAVJ6i+/YCbwVs6gFvu57UEunUS5omCixXQ5olr
	 muYT4u5crH9ZU4uk6YH0HHhSweoP251MLj/x7aF50p4uiTs4vuLIQhwTiF7f3m5vL7yvV
	 /bwlujHZM/CbsEJWhEnMvCZWbt2CkcdarcHcyZFWuFPnwUFkL0EGDGjabPT0po73OJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711598;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Rli06/ekNBHTw3Zjm/JsTnoJe1qJDKbUTGrAg2t+jac=;
	b=QX7z7roivs26BNXGdo7qEacyK1bS8XwyWX6cR8KArrXNBElHkMEBY5N1+SXm1Dnu83cA
	 y91E4Tgn75UKZobIAzoNB46n/z/ZajLzkNMHH94fy3W6gw/E8q2xHGlRGVWVhiJrID3EQ
	 7Onc8ZYJWhEejueBlVs+C7vcs6lvRhj3NT1fEl+80BdytXq2GOr1nhENvN22U3KUVfNlf
	 MuDBw3pGaKLNgL6mVZeBnaBHmCPXu5hSNLue6cNTvNZ4UbjJgWhWWsVZzcj4LTVPgRwXr
	 OFpYZGUtvuPtAKl4hwBrqpuC8klzfl4yDLOdE265+l+YiRWlraFXzJq69yvE+9c7KRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YWTgmxhT;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA1D606A31F
	for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 10:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCA1D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YWTgmxhT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:From:To:
	Content-Type; bh=Rli06/ekNBHTw3Zjm/JsTnoJe1qJDKbUTGrAg2t+jac=;
	b=YWTgmxhT7GLJwN+aq+3hL9E1pIIo1rk3DmJPSL9jMOJ3K07WhmT1U4C4u6MUVb
	MLzTbZI9cj44acrVx8Zoh82Ue+iRk9ssfVjbvDR5od1C29wSDbS5Us5KVR5IXD3o
	lN/nzzzxRh8VHaNZLuHaMW1Nh+LKpXI5fehwzHXROEIWY=
Message-ID: <c352b51c-6572-4157-8f71-72c8137728b1@163.com>
Date: Thu, 31 Dec 2026 18:06:06 +0800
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
Subject: Re: [PATCH] exfat: support FIEMAP for regular files
From: Chi Zhiling <chizhiling@163.com>
To: Qijun Xie <xqjun0315@gmail.com>, linkinjeon@kernel.org,
 sj1557.seo@samsung.com
Cc: yuezhang.mo@sony.com, exfat@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, hch@lst.de, preichl@redhat.com
References: <20261231010318.257832-1-xqjun0315@gmail.com>
 <ba81c951-8da6-4fa7-b1af-1b096fabe7a1@163.com>
In-Reply-To: <ba81c951-8da6-4fa7-b1af-1b096fabe7a1@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgDXlDsOKTZrOg_GPA--.16700S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWr1xur47WFW7KFW7Jr43Jrb_yoWrKrWDpa
	95Ka15KF48Xa4fuF1SgFW8XFyF9w1rKF4UCry3Xwn8Zryqvrn7KF1UKFyj9F15Jwn7Cr42
	qFn0gryUWrnxCrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zR6nQ8UUUUU=
X-CM-SenderInfo: hfkl6xxlol0wi6rwjhhfrp/xtbC3A+1U2s2KQ8ZDAAA3b

On 12/31/26 5:18 PM, Chi Zhiling wrote:
> On 12/31/26 9:03 AM, Qijun Xie wrote:
>> Allow tools such as filefrag to query the physical layout of exFAT
>> files with FS_IOC_FIEMAP. Use iomap_fiemap() as suggested in the
>> discussion of the earlier generic_block_fiemap() proposal.
>>
>> The seek mapping reports a hole at the exact valid data length, even
>> when the rest of the file is allocated. FIEMAP would skip that space.
>> Clear IOMAP_REPORT for the lookup, as swap activation does, so that
>> fully unwritten blocks are reported as FIEMAP_EXTENT_UNWRITTEN.
>>
>> Round the lookup out to filesystem block boundaries since exFAT can
>> return mappings trimmed to the requested byte range. Take the inode
>> lock shared for each lookup and drop it before copying extents to
>> userspace.
> 
> Hi Qijun,
> 
> In exFAT, VDL has byte-level granularity, while the mappings returned by 
> the current implementation are block-aligned and cannot reflect the 
> actual unwritten boundaries. So I think whether implementing 
> FS_IOC_FIEMAP for exFAT is worthwhile still needs further discussion.

I just noticed the FIEMAP_EXTENT_NOT_ALIGNED flag, which seems like a 
good fit for representing cases where the VDL in exFAT is not block-aligned.

When the VDL is not block-aligned, we could simply return byte-granular 
mappings and set the FIEMAP_EXTENT_NOT_ALIGNED flag. I think this 
approach is worth considering.

Thanks,

> 
> Thanks,
> 
>>
>> Made with an AI coding assistant, reviewed by the submitter.
>>
>> Link: https://lore.kernel.org/r/YPao+CL6Cm1ZetBs@infradead.org
>> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
>> ---
>> Based on the exfat dev branch. Tested under x86-64 QEMU with lockdep
>> on six sector/cluster size combinations. Checked filefrag output and
>> compared the reported physical offsets of a fragmented file against
>> the unmounted image. Also checked unaligned requests, preallocated
>> tails, SEEK_DATA/SEEK_HOLE, concurrent truncation and swap activation.
>>
>>   fs/exfat/file.c  |  1 +
>>   fs/exfat/iomap.c | 29 +++++++++++++++++++++++++++++
>>   fs/exfat/iomap.h |  2 ++
>>   3 files changed, 32 insertions(+)
>>
>> diff --git a/fs/exfat/file.c b/fs/exfat/file.c
>> index 302e404ba..4ef5bde10 100644
>> --- a/fs/exfat/file.c
>> +++ b/fs/exfat/file.c
>> @@ -1381,5 +1381,6 @@ const struct file_operations 
>> exfat_file_operations = {
>>   const struct inode_operations exfat_file_inode_operations = {
>>       .setattr    = exfat_setattr,
>>       .getattr    = exfat_getattr,
>> +    .fiemap        = exfat_fiemap,
>>       .fileattr_get    = exfat_fileattr_get,
>>   };
>> diff --git a/fs/exfat/iomap.c b/fs/exfat/iomap.c
>> index 2479840c6..191761400 100644
>> --- a/fs/exfat/iomap.c
>> +++ b/fs/exfat/iomap.c
>> @@ -192,6 +192,35 @@ static int exfat_write_iomap_begin(struct inode 
>> *inode, loff_t offset, loff_t le
>>       return ret;
>>   }
>> +static int exfat_fiemap_begin(struct inode *inode, loff_t offset,
>> +                  loff_t length, unsigned int flags,
>> +                  struct iomap *iomap, struct iomap *srcmap)
>> +{
>> +    unsigned int blocksize = i_blocksize(inode);
>> +    loff_t start = round_down(offset, blocksize);
>> +    loff_t end = round_up(offset + length, blocksize);
>> +    int ret;
>> +
>> +    /*
>> +     * Unlike SEEK_HOLE, FIEMAP needs whole blocks and must report
>> +     * allocated blocks beyond the valid data length as unwritten.
>> +     */
>> +    inode_lock_shared(inode);
>> +    ret = __exfat_iomap_begin(inode, start, end - start,
>> +                  flags & ~IOMAP_REPORT, iomap, false,
>> +                  exfat_get_valid_size(EXFAT_I(inode)));
>> +    inode_unlock_shared(inode);
>> +    return ret;
>> +}
>> +
>> +static DEFINE_IOMAP_ITER_NEXT(exfat_fiemap_next, exfat_fiemap_begin);
>> +
>> +int exfat_fiemap(struct inode *inode, struct fiemap_extent_info 
>> *fieinfo,
>> +         u64 start, u64 len)
>> +{
>> +    return iomap_fiemap(inode, fieinfo, start, len, exfat_fiemap_next);
>> +}
>> +
>>   #ifdef CONFIG_SWAP
>>   static int exfat_swap_iomap_begin(struct inode *inode, loff_t offset,
>>           loff_t length, unsigned int flags, struct iomap *iomap,
>> diff --git a/fs/exfat/iomap.h b/fs/exfat/iomap.h
>> index 4b3cadf40..cae9e521f 100644
>> --- a/fs/exfat/iomap.h
>> +++ b/fs/exfat/iomap.h
>> @@ -22,6 +22,8 @@ extern const struct iomap_write_ops 
>> exfat_dio_gap_write_ops;
>>   extern const struct iomap_writeback_ops exfat_writeback_ops;
>>   extern const struct iomap_read_ops exfat_iomap_bio_read_ops;
>> +int exfat_fiemap(struct inode *inode, struct fiemap_extent_info 
>> *fieinfo,
>> +         u64 start, u64 len);
>>   int exfat_iomap_swap_activate(struct swap_info_struct *sis,
>>                      struct file *file, sector_t *span);
>>
>> base-commit: 5dc3ce679ee3f4328953a3c9cb9ecdb6220adddb
> 

