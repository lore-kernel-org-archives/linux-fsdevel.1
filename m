Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534848;
	b=tjgxaY1LZHlI2RB1TARANTotyvaBlFQ2inRVYxtliUrLizVXXFyVkxT79Oh53/Rx+C98
	 wuJN1cDy797ESB9bQceOXu4Li6KCXUipvnC05EjT/128Ky2weJFZEtATkCyUKX+VuJAgg
	 TpBQsYRP0IKD8bb86sp2oIzX9aWsxm2h9S3rYPgT+13Y3f0PUeOzQZ3HSunvfR7UGERw5
	 522l2WdG/rJWlnWW8TtKFvJPp0OmTqeDRa8bwnWhoQCQv4Y463TtaLmlLQm6r3R5ywOlt
	 1aSUyyDvmBiGbAyCqAOh+3SIqRwdncDntfoWaimEpPiiznIOya+tSpRMgbDOsKdUnOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=oOlH8C3NCQAJhSs70sdFekniQledxzGFTH7Ot7j6u98=;
	b=rqZMWJKgw0a4/+nRnCvUv+sZYQb3PA+K0IgOp2rV21zD1eqlyQ45V4BGrdoxUhAWBMKE
	 1heu9Rwxqitab+99r2ESAUk6n+smEAaaYndItMIbbHUFx2BHjOcWls2KKnPmdMzTE5wOZ
	 Fws+3aES4cBxxeLhV1gT5PG7pXWmkkY9er7STAxspedEWAXQ442IVfuOI+YrvbPqHcGRo
	 0L1Rm0hr5pg2Sac5ftSJpbh1MCsfC036VDnp0mJ4Z/DsNmOlPOxkPlEDKLRNQ8yYZYYQB
	 3fC6KH9ATWsMBIqoqpNCPBYoM4+MfpuJGzXFd4T6ZkJaVxSnC3hIFNRLPB0Jy4dH+mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wb7hpjii;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03DA6606A336
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 19:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03DA6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wb7hpjii
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-702fd86d674so958996eaf.2
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 11:14:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797534843; x=1798139643; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oOlH8C3NCQAJhSs70sdFekniQledxzGFTH7Ot7j6u98=;
        b=wb7hpjiiVDvkgfqZhP2gEvtGnLI+aUBaxqSE122Mp2vokVe4K7c44gBjBpJd2E8oBk
         URnzIY8wLo+CutizLnW8RtUthA8Odz6qRcTO6gNlI+LHpzhzk8WN29w82MU8cY7Z3rWb
         Qbyeq+FUVrQA0s5iniMZxL5bbv7q1IiwDT4lr/xmS67nbw8R4FAEUb+4OqAYlB1P8QGB
         ZpE74gjfy9kgTaoetDmxQbl2p1t7N/lOiCMMh8CqSdfPNcybySwzMK992X2gBwvpbvev
         gDTCBw+AVtzDzzfIC5O7lFo0ptOqHTCmJT1jQgVF/0s8OMe7ZD8hg/cNMjEfrlmOev9H
         I9Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534843; x=1798139643;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oOlH8C3NCQAJhSs70sdFekniQledxzGFTH7Ot7j6u98=;
        b=U30nBpGKPRpgpj4XiOPrzF409Dz6uocteBRVgNBp6CB8FDusq1cVEBvz/f628I/8ai
         q8/bv4HFpxYWSHRUc8nCJUGKNMb6q6ClLOt+rXdJGH1PGpgG5cKc/78vPsrMpCXO2FwU
         +4zZKeprn6IHMIEO4PtsNnPzZVDE4QlOIZ4d28C/sU26WzBQbZ5o2S7l0tCDxc+348k0
         xiVs0UwZzQoCzWfVCmu24mq7vR+o9/sixg7dwMqfAV4toL4kkxrVJRU2EutAI1bjeYDp
         yiaHFEAz/nt1c10T3uu46QJZNpDIIlPu0cc3qk7aNX13828m2qn6XsoSQMVmc0o13q1D
         UPvw==
X-Forwarded-Encrypted: i=1; AL+hErF4hlucwDSuD3vI3hW5JZsgw6kXw45YYXAxYti5ULhHq8ERK3jQL7GyuX981vnPsHYm/BgDlcIE2MEI+MaW@vger.kernel.org
X-Gm-Message-State: AB4q+uFi9U2FywpUrz8CT1cj4Rn4lElyYsXkLX31N1ozUNCYYEcR4DH6
	mDkYydayoGKq8Fb3JY9fIfFkbj6oRSik7zjwLUSOMLBMgeVPlVhCkKUjuFA1dNcCtZE=
X-Gm-Gg: AZFdTZdTsudLT3XmB43UarZXPChdfCLD4+BPTChV6Kp5EBhI0OeCC9jJWRNFpt8QWQ+
	grhitO2xGlQ3n2EkLUOsVPSdkeyE0XIc/Kx5N4nwVeVvYQkEl72UkrhfX9VCIIcr2to0ZXRm3T/
	S3WANvtD4xoxw1r32bcU6CgqrDpoBwLQmrpuObC7PgPiZpfMoCTZ6u0Xx2XnVb0+0AW9jVlRxrx
	xf+Hb3Ci5d9HAJafA6gBQN09JfpaOhUZvReS/MdN0vAQgjMEdMuAj2qm/11Wqe8NjqvWngL8A/V
	B7Lx+CqhuYLIkmuC0hcyZ1/oEZp2k/s3lDKVBVP/+/YH3GF49EvXdfsaXRK734BB+s/OyPfchsI
	02W5Ea2Z4QhTAUdzHX007DIwnYsmZV9IdTY4kwS+p2VvLxWGDzrSiKnnizciWV5Dr9zJxvJW/av
	xS4KMo7NXZbL2Ge5qIE8txk0GfhDSZCZtsVAhmSxUO0ChGpK8chykajnXU2xCv6DsMUZgM1NHKM
	uLJKU2hNcqbopD7b1uVZt/tyv2mZ443yglf+PwZJVqSLQ/+AbZraSK71eT63qtgBf4i5ABQ0Ej6
	QMvs98M34GbXTtBZRhogyF94NYqQhEwdqe2Yqd9VJDBAjso3QJpuZHmS8MAEGN2IGKnFBsF9S7y
	DiSq54Schlq6bhiAKYgEeZw2t1tg1R2rT3d+c016zuPsmRWIyzSWlu+iDWNjDfgNqsYvO
X-Received: by 2002:a4a:d4c2:0:b0:71d:354a:601b with SMTP id 006d021491bc7-725cec0641bmr1825020eaf.2.1797534842801;
        Thu, 17 Dec 2026 11:14:02 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e0fadsm9806188a34.22.2026.12.17.11.14.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:14:02 -0800 (PST)
Message-ID: <883e11a2-6634-4d0e-ba7e-e6e21cecc235@kernel.dk>
Date: Thu, 17 Dec 2026 12:14:00 -0700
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
Subject: Re: [PATCH v3] fs: shorten I/O that would extend past the maximum
 file offset
To: Matteo Croce <technoboy85@gmail.com>
Cc: Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Ding Feng <dingf3ng@gmail.com>,
 Paul Eggert <eggert@cs.ucla.edu>, Benjamin LaHaise <bcrl@kvack.org>,
 linux-aio@kvack.org, io-uring@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>, Mateusz Guzik <mjguzik@gmail.com>
References: <20261216165236.49641-1-technoboy85@gmail.com>
 <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
 <07da5c7d-c883-4fc5-aa93-1c40842b3b2c@kernel.dk>
 <CAFnufp2KAY00pL0p8p=rj2tgQHxB6TATonKoOtpCjmMWkLAw7w@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAFnufp2KAY00pL0p8p=rj2tgQHxB6TATonKoOtpCjmMWkLAw7w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 12:11 PM, Matteo Croce wrote:
> Il giorno gio 17 dic 2026 alle ore 17:55 Jens Axboe <axboe@kernel.dk>
> ha scritto:
>>
>> On 12/17/26 9:49 AM, Jan Kara wrote:
>>> On Wed 16-12-26 17:52:36, Matteo Croce wrote:
>>>> rw_verify_area() fails with -EINVAL any read or write where
>>>> pos + count would exceed LLONG_MAX, even when pos itself is valid.
>>>> Such a request should not fail: a read should return the bytes that
>>>> are there up to the maximum offset, or 0 at end of file, and a write
>>>> should write what fits and return a short count.
>>>>
>>>> This breaks ordinary programs that read a file up to an end at or near
>>>> LLONG_MAX, even with ordinary buffer sizes. For example, dd fails on
>>>> the last block, where it should get a short read, and cat fails where
>>>> it should get end of file:
>>>>
>>>>   $ truncate -s $((2**63 - 1)) hugefile
>>>>   $ dd if=hugefile of=/dev/null bs=1M skip=$((2**43 - 2))
>>>>   dd: error reading 'hugefile': Invalid argument
>>>>   1+0 records in
>>>>   1+0 records out
>>>>   1048576 bytes (1,0 MB, 1,0 MiB) copied, 0,103536 s, 10,1 MB/s
>>>>
>>>>   $ (dd bs=1 skip=$((2**63 - 1)) count=0 status=none; cat) < hugefile
>>>>   cat: -: Invalid argument
>>>
>>> Err, guys, is there a *real* usecase for this? It's hard to imagine some
>>> application just for fun accesses a file close to 2^64 boundary, has larger
>>> length and expects things to work... I understand that theoretically things
>>> should be working like what you write but IMHO it complicates the code for
>>> no practical benefit and only opens avenue for bugs where the shortening
>>> will surprise some other code in the kernel.
>>
>> Agree, I feel the same way. If we could fold it in with existing checks
>> it'd be a lot better too, if it needs to happen. Also not convinced
>> that's the case.
>>
>> --
>> Jens Axboe
> 
> Hi Jan, Jens,
> 
> Fair question. The 2^63 file is only the simplest reproducer, the real
> problem is with large counts, and it shows up with ordinary file sizes.
> 
> I hit this while experimenting with splice() in cat [1]. Like the
> existing copy_file_range() code in cat, it passes a count of SSIZE_MAX
> rounded down to 1 GiB (0x7FFFFFFFC0000000) and loops until splice()
> returns 0. With off_in == NULL, splice() fails with EINVAL as soon as
> the file position reaches 1 GiB, because pos + count then exceeds
> LLONG_MAX:
> 
>   lseek(fd, 1 << 30, SEEK_SET);
>   splice(fd, NULL, pipefd[1], NULL, 0x7FFFFFFFC0000000, 0) = -1 EINVAL
> 
> So piping any file bigger than 1 GiB fails, no huge file needed.
> 
> copy_file_range() with the very same count works, because
> generic_copy_file_checks() already shortens the range. And short
> counts are nothing new for callers: the VFS already shortens every
> read and write to MAX_RW_COUNT.
> 
> That said, I agree v3 touches too much. For v4 I'd keep only the paths
> where userspace actually hits this, read/readv, splice and sendfile,
> and leave aio, io_uring, the write side and FOP_UNSIGNED_OFFSET out.

Not sure what that means, why is userspace only hitting it on those
paths?

> Jens, I can also try to fold the clamp into rw_verify_area() itself
> so the callers don't grow extra checks. Would that be acceptable?
> 
> [1] https://github.com/teknoraver/coreutils/commit/2f424e60d29df6ba0e654bf0354e238ee5ec90d6

Yep I think that'd be much better honestly.

-- 
Jens Axboe
