Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798248238;
	b=T9LyXqXkPE2HQniXebMeNvc+2uELleTaw4qCgEbchEFawhkHBGpXVndqEFjDNmWiaHrF
	 C6vdiPkVABwB4eHjVEBK+8hiAVyfLTBgY+M1eX+90FZrdMLC+B45Z4Q4n/DbYsYGH8Kqt
	 phXxodMawYpe2sxE4oCsTxK4Bc3qy6VQgZIR5HO43h2ouq0bU1kzAbyCyWQeGlSk6xm3g
	 Xqk/tj2CtZJZV8BHm8+jJSrf2p36dmwT8V+9ep4h9tJwRAkfg0ShuSAdK8UTL+UI0Wmn7
	 HY4qjBMpAqvBUpGQzSgy2NtgUE8o7DSoOCnF+CwHmsgWpTJHYlCnszshqcmruWbABmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798248238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xNcgCRWN7T5CnUY+nC/Ix0yJRms60g0TBDPk8EtevVg=;
	b=eDBq4Cl35FPDcE4ndZzC61wiI0L6UM5fJG0QofawTPqKBg6Qq+8ELZ7GB0AOvkveQ9ev
	 7+1xkhfFDUjOk4cPGI1eJTvFlXKvCZGv5U3Qvj9Tr1O+vKMyG7hKHFQg4bTASsw8exytG
	 wYUsoKPTC7z4ls4W3aWuBVjHPjxp1b9RDQI2eBT90yWGV0wgutaWuJQVtGAO0nfplduO0
	 dXOOBQZr28pAxpQ0vU6pIgF/qx2/mmWSgcMtn7lugYqHQ6x3VkzWPwfDu5spR8RzypnbM
	 EiJZGUYato6UNFWpNzDbHtgkuB7H5TL6r8nmAEsPUM54JG5q9sRVBIE8cMI8EBP7CSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=AHliLtDI;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F20D606A320
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 01:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F20D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=AHliLtDI
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1760529f8f.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 17:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798248235; x=1798853035; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xNcgCRWN7T5CnUY+nC/Ix0yJRms60g0TBDPk8EtevVg=;
        b=AHliLtDIsgyGq0RDmTyZdgJQ6D4fwLK6gcfM/7LKGHL+jygclhRJ2M6yLvv8l/A88H
         hsPX0dhuh4KOKu8QSDGRXyp72hME7vmMD4DSql6/84gvYTBoeb62Xp3zRdFawzInIxVH
         e5pLzSxs4JkzEmorrt9j7mNQpoMDVxG1SGZm+91IJH9I4Eh5L/wmg0ZCR5NcqJ3ytIyx
         nBBrWorZjdC2PDJ4iZws8nQjJROsEo+sdwtVcNwkXv8aGAsA/2bAdiFUL9QmrOHD6oYb
         ItgAghlRKkbz5Nir5wisXZ1QUMsAUxCl8P1oYnZvampUP/GDP3Jyp3vImRwL/cC8v07l
         4myw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798248235; x=1798853035;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xNcgCRWN7T5CnUY+nC/Ix0yJRms60g0TBDPk8EtevVg=;
        b=OxmUo6/vEGCA5ZqaSFRjiHwl34X9UBSk2oR71Ndl24Jmlkubq/xCrakevRQh3QTwYz
         Nmm1nlsSjH9ilGJkAVq61MYPJbGChysK97v/spscKQLe7MdKYBdiMPVxz+wVjqzVyG9/
         wIzqxw8Fx2AFlVPvPLZc9zzH0ereTi7hqCvno2sGbJdElHN7F7x1bKj798gI4KarEl0H
         tNGtg/J1JL16S/mMNPnaMggcekSixuGzCM8DALS9GZWIeTenRaRM1RNuurJ3Ja8NSdqK
         DzYgorGyfvDB7KZONaSVNGPxC90iJOANKCEpqX3lL/NKxVtA3IuHln6Idq+y/Uhysd5X
         u/0g==
X-Forwarded-Encrypted: i=1; AL+hErEO1lqe4PQNWYBKe7ZA3tARYIDkouTWlwwWKkm/rBaorWFQclMEggFGVteiVFjEYu6lChDnf4coh+6eAp34@vger.kernel.org
X-Gm-Message-State: AB4q+uFE2LuA6JeBOZ9cbqHJxKBG0LVFfmmLpc2fnrZ6QAJVv0bDk2CC
	zu6FSVQrpwiKVMGe9+VnZkrQuZte0/HhpRkMusUkuqzoBQ1e8vrv0HYJU1QNE5bKohE=
X-Gm-Gg: AZFdTZdcfmTk0g8pAQV6dJilLxJdcHPTrMnl7scKRZo79QxHE8O8dGyOR+A+ezUU0C4
	yqFh+u2IYmG2gJI3BsYNw9Nf0RQKPIyyfRAL4H+mEhJ6rvED9JGBQ/AaulFJVDlMLC7med9o40U
	kV1mI6JuVW50ThT6kUxwqOvt1GLAeZQgkBWwjf4/f3TnhnA4NNGh3kV2rmcRggbx36qlBwThZ3X
	1y0Fk/7bn/59tyWhotCumOnhOTOZkE8Gid3G4gHNRxVR6wo5NgjcjD++wvQCudDaMF7JEvcFGZ1
	n47ddoFAf8edzou+k1SeaIku41vhzegWCQc1SnG9f0Z7iwqPzTk9xFsUh3SR5L3chBESf8Xc3J+
	fAopVxadUyKNzofuKPYwFzDk54wxj1D3DXMudDtu/05opq9U3zsB22KUZ9EHa7AuSHSoyLfeVNJ
	L5V9W+KQbBRubECRkX+kreI3FnTY7LluG9Uym6v1wZoPHeyaglPkIygT0YsvXsXVb94+3szcwGS
	8xuEbRZCgGXJHH0N21rlD1TKW8KDIU8ghZmkrnovkj+w52HdMuNAFRjVe/6namPswkGlQH4U1/W
	UKkXtfQ/sChibI2CY+6IHEdEJ/k1W8f6uBKRPBOk+2QBpYv9vf4MsHR5xcPLpbsWLgmCHZh8PhO
	h5qe1w5djdXL9QhrOZ9+iSA5Swbl55lbDB02GgrNs/53lMPnRFvAMsTSXvQq2kK+d8LqBYVpMxn
	iEi1Vpa1Zbd872IDdUXzzqeDoK0g==
X-Received: by 2002:a05:600c:468f:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bdcf8af11dmr231439795e9.19.1798248235106;
        Fri, 25 Dec 2026 17:23:55 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm132417575ad.70.2026.12.25.17.23.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 17:23:53 -0800 (PST)
Message-ID: <790426ed-e323-457c-b8e2-4704cb74897e@clyso.com>
Date: Sat, 26 Dec 2026 02:23:47 +0100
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
Subject: Re: [PATCH 00/11] cachefiles, fscache, netfs: fix wrong data read
 back from the cache
To: Markus Elfring <Markus.Elfring@web.de>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, netfs@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>, David Howells <dhowells@redhat.com>,
 Paulo Alcantara <pc@manguebit.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
 <64119745-8718-4cbf-892b-346a4de317a9@web.de>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <64119745-8718-4cbf-892b-346a4de317a9@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

On 12/25/26 4:01 PM, Markus Elfring wrote:
> …
>> ---
>> Xiubo Li (11):
> …
>>        cachefiles: fix the accounting of parallel copies of read data
>>        fscache: mark an object dirty that is opened for writing during lookup
>>        cachefiles: record on disk that the backing file got a hole
>>        fscache: report that a write to the cache failed for lack of memory
>>        netfs: read from the server if the cache can't be queried
> …
> 
> How do you think about to sort (and group) desired adjustments by subsystem specifications?
> 

The patches are ordered by dependency, not by directory.  For example
06/11 (cachefiles) skips the xattr update for a cookie that is in use
for writing, because that object is marked dirty on disk, and that only
holds in all cases after 05/11 (fscache).  They all go through the same
tree, so I'd like to keep the order.

Thanks,
Xiubo


> Regards,
> Markus

