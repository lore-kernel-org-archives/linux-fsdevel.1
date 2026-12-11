Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976000;
	b=yHM5K8JAmgumFbCeVaqLro6FFNYQshoU3FHfPYrButA+Dh7XWKhjc+rbwO1kuUbu4Jiw
	 JpmFmzFAH00cOcFwK2TgVViwKAWFjxz+VUmaOvpxocvMMNL6NX3FCJxnf4UmUPo4zNxUB
	 6JJpcTCOhLFxL5hKFwv7S4GKqoKACxE3SF/fBdzTh6dTLtGkhZ/sR67ZioYonV911XWbe
	 ZrT4ztSHYbgJ4cWrUK0sLL7Yt7wolRXjTws21sPcrPnSzxQ+wa/onZuOjIf9OVikSJlMG
	 bWUfXbKvDtbeeWKet9PvaNArtalxRkOwincb5G6+j4iryXUEuTXSlhhiCafBflLVg6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Zz1mVC6iJTkUgCgNB8mWHrmKmY29auK34ZKMdsHDLN8=;
	b=fya2/nm5P5YVnA/F8UUNdKpWieHnDm2w9daLx5NBraZKiBWHG3nG5qSg+gPviPLm6+9U
	 /NvIPn3uikri9UWxsAEMYeC5Xmrz1Dmm00Wr38xXT9kpAtZ0wBQWM0IcSbxGjVfFoAcLw
	 RT9iVEIW9l8RF7cZQrn8pbccQ0j3XW3l/+y5rVZ7BtoGhyzPH4M+I5EHI+dmPT5a8ziJ+
	 jlKwuKddCoNCAIX8B/Rz1E+CWyLJwVbU4PVQgRfgvpA5QNF/sOjlU1OxDbBr3iDAaeXfr
	 JkmqDAtCVeyCwydMBgts8LD4hR/D4TyZRPhMGzEsKn6W1jcWV/UBJ4zasmqV96ubfBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=h5CDZSoy;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E941C606A31D
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 07:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E941C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=h5CDZSoy
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso301056a91.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 23:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796975999; x=1797580799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Zz1mVC6iJTkUgCgNB8mWHrmKmY29auK34ZKMdsHDLN8=;
        b=h5CDZSoyCJ353GX00A7XI7TqikBi+zjpkDx/62qXQXaLFN2PuqpllEen7a/gCPbqOa
         KmV7+AnT99Zg5WPUSzD1HDZ/TMSvNc06AGswcS/H5GP93LZ8xT7AwZdUKpTdTK/gZK/5
         2BYY1NXPINo8FWI8nRQQ97uoFvvigETK/UYpXuH2xwBpDWpmzGO6eS0rjWons3XRxSHB
         7FovC6+8G5Y1GdLiFN65FB6+GcR5IlYoQe9YhTuQMW8neZuZwxMhQFBRN8LRl+fl+CER
         101onwKDmVQ3+/0clnFdHKd5EAfgmRpgZS+sYtsd9LCtg+Kw/HUyU9ILZr/ZS/ccbKmr
         MbeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975999; x=1797580799;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zz1mVC6iJTkUgCgNB8mWHrmKmY29auK34ZKMdsHDLN8=;
        b=pjZ7XDvdU2A99vSXf6hat9M+2BazEyjcuAgpv0DvLFuC2R2fr6n3w5KgYLAC0JandB
         u404dFuElTkIdKhVFWEDtyzasJFIhrg3e6Z1ti7DXBycJa3GjI0iDc+JZFVzOczBJiHV
         Nwn4CagBniJia6EuxkFlQvaFSTOr71wQSEzJ/OGAA3DzcCKMuoEr3/KJDrscBXvnKUUU
         G2h8fF4qMx/knLpxCCl6R50PMyd0y45XwsAqji2UhGsbOAv5o366KGSJqi1ys03IBx2Z
         J6kEUWlgcb5nVV/VOuMZE+yFm7nC1q1MxlHnRtRcr75MNNGry4LNC58CrHVpUT7cQGTz
         FaUA==
X-Forwarded-Encrypted: i=1; AL+hErE5KUmtggTWOgYShKjEOZocCH+v6f7hsibX/cishhKoHdBu+FjPsMWvieaEUob3fQZ51rIXoF2JTGTa5EhZ@vger.kernel.org
X-Gm-Message-State: AB4q+uHlSi5h05CUYA+L+22BQQ9QPkn1ZVW2Q5uM1JKlyN/K4s74yv0q
	p+AgAkriiVeyBJbQcBiqf1vkpUSdxkiVz0u3FPKrHYi+W5HLCYBE5lF+0eSWNWzsB6M=
X-Gm-Gg: AZFdTZcB7SoxTmb9I0XXeyOCXUdGtt9Y+7vn40bRuz26nMy8R4kIM9c68+hxMQxz5Pm
	+m3adLS8Hgvq96FiHWbahITmMTVB3hkOVlCC/TehRlpQOV2P1HEUM6hPCD7JL3mnId7h6Yjem6+
	lm51UV5fUOzzMb33TYWpsW6/Zxs0E+IcvUNbAb1K/W+Q21W7CQjPqn9asH3ZYcI2+j+nKZv6PM5
	IkU1ISF9Xxq6hwPOVbYkGKWpNY1wRVq5FPMfH5euF7ovSYqCrPgREPsx+kKx4LfI5bInlU8oLoV
	kyWyW1cOjwNCPihSUqniBD3cxjNWspIkAIzh4PyTPUIL71pPklvqKvzej8w7yONm/ryqyrWoNDN
	kFs+K8QQpMIQAW1//YfC3gId8LdpeV4ijFaCot/IDnOvPIuDUzA+hk3BaK55i/oCHFEb77iNmnb
	+Wr0Z8+Fc9g2+DLufWqqty8rybQyQHCT9DEW66hJ0mQFXCnUMjs1GZPF9eIJWUQKcgy+ddC4D4J
	lJQBfD6MCtQbdfNz4NgG2xNjk5J86NUktWIFqNHgCYSI7GCmaAe8WRPsU+WhseXct6kE4xq2XKs
	wOMqYaF+hV7/It5GHQ9or62GXVdoHw/x8cBOEMewTARr0v+zFHr3rsACwi6vsaEY6MMvPH7RfA=
	=
X-Received: by 2002:a17:90b:1c05:b0:3b3:ff70:4d0d with SMTP id 98e67ed59e1d1-3b8ba7e60a8mr1631570a91.14.1796975999096;
        Thu, 10 Dec 2026 23:59:59 -0800 (PST)
Received: from [100.81.10.186] ([61.213.176.59])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b92b9a82sm1648034a91.1.2026.12.10.23.59.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 23:59:58 -0800 (PST)
Message-ID: <53366250-8d69-4c90-a706-644d515e1048@bytedance.com>
Date: Fri, 11 Dec 2026 15:59:55 +0800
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
Subject: Re: [RFC/Question] ext4: should writeback clear pre-existing dirty
 folios in emergency state?
To: Zhang Yi <yi.zhang@huaweicloud.com>
Cc: linux-ext4@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>,
 Andreas Dilger <adilger.kernel@dilger.ca>, Jan Kara <jack@suse.cz>,
 Baokun Li <libaokun@linux.alibaba.com>, linux-fsdevel@vger.kernel.org
References: <20261210121541.1588704-1-sunjunchao@bytedance.com>
 <6a2ec228-4da0-4f46-aec9-b1205753e5d5@huaweicloud.com>
 <5eb52846-5a3a-495e-9080-299db585e74b@bytedance.com>
 <0f0b2e1c-0549-4e90-beb4-117e47c8932b@huaweicloud.com>
From: Julian Sun <sunjunchao@bytedance.com>
In-Reply-To: <0f0b2e1c-0549-4e90-beb4-117e47c8932b@huaweicloud.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 3:22 PM, Zhang Yi wrote:
> On 12/11/2026 11:40 AM, Julian Sun wrote:
>> On 12/11/26 11:28 AM, Zhang Yi wrote:
>>> On 12/10/2026 8:15 PM, Julian Sun wrote:
>>>> Hi all,
>>>>
>>>> We recently ran into an issue in production where ext4 still allowed new
>>>> dirty pages to be created after turning read-only on error, which has
>>>> already been fixed upstream by Baokun Li's series [1].
>>>>
>>>> That led me to wonder about a related question: what should happen to
>>>> *pre-existing* dirty folios that are already in the page cache when ext4
>>>> enters an emergency state (EXT4_FLAGS_SHUTDOWN or EXT4_FLAGS_EMERGENCY_RO)?
>>>>
>>>
>>> Hi Julian,
>>>
>>> IIRC, this topic was discussed before, ext4 does this intentionally,
>>> because we wants users to be able to recover as much data as possible
>>> when the filesystem goes into emergency state. That is, users can read
>>> and back up data from the dirty pagecache, reducing the possibility of
>>> data loss. Then there was a hope to have an independent switch to let
>>> users choose to give up this part of the data, but it seems this has
>>> never been implemented. Maybe Ted and Jan can provide more details and
>>> thoughts. :)
>>
>> Hi Yi,
>>
>> Thanks for the explanation. That makes sense: if we cleared PG_dirty
>> and only kept PG_uptodate (as XFS/iomap currently does), kswapd could
>> reclaim those clean folios under mild memory pressure and subsequent
>> reads would silently fall back to stale on-disk data (or zeroes for
>> punched delalloc). Keeping them pinned under EXT4_FLAGS_EMERGENCY_RO
>> unless explicitly opted out is reasonable.
>>
>> However, what about EXT4_FLAGS_SHUTDOWN? Once the filesystem enters
>> shutdown (e.g. via EXT4_IOC_SHUTDOWN or surprise device removal),
>> ext4_file_open(), ext4_file_read_iter(), ext4_file_splice_read(), and
>> ext4_file_mmap_prepare() all return -EIO directly, so users can no
>> longer read and back up those dirty folios anyway.
>>
>> In that case, would it make sense to distinguish the two states
>> (similar to how F2FS drops dirty pages on shutdown but keeps them under
>> errors=remount-ro): clear dirty folios on EXT4_FLAGS_SHUTDOWN, while
>> keeping them pinned on EXT4_FLAGS_EMERGENCY_RO (unless an explicit
>> switch is added)?
> 
> Yes, that makes sense to me. It seems that keeping dirty folios really
> doesn't help in the shutdown case. But shutdown is currently used mostly
> in testing, and it seems rarely used in production. Do we really care
> about the leftover pagecache in the shutdown case?

Hi Yi,

One production case I had in mind is surprise disk removal or device
failure (e.g. NVMe/SCSI/RBD/DM): since commit f5db130d4443 ("ext4: wire
up sops->shutdown"), blk_mark_disk_dead() -> fs_bdev_mark_dead() also
triggers ext4_shutdown().

Because evict_inodes() there skips still-open files, if a process keeps
fds open on the dead volume, those dirty pages stay pinned and can
cause memory pressure or OOM for other workloads on the same host.

> 
> Regards,
> Yi.
> 
>>
>> Looking forward to Ted's and Jan's thoughts as well.
>>
>>>
>>> Regards,
>>> Yi.
>>>
>>>
>>
>> Thanks,
> 

Thanks,
-- 
Julian Sun <sunjunchao@bytedance.com>
