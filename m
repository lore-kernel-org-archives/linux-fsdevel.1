Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977275;
	b=r0ckC9VV9XyhNvEU2VqaDTPk5QVpWFLBS0NwIRuLm69tMAro8+lpLdQYnyot6Wcu7DvG
	 SjtwoTh8MYKbfO867/U/DdLiJcXQneJrZ4h2Xy6QPg4UXP3N11kbrXgPlTqV8SSxFNjmB
	 UGZ3ujKMsj/DWmAQORJxbjSVlsDzyO8cy/KY4OOYXC/xAfVy5DfHYWsdv0o8h9hanpzxz
	 3KI+MMvCVa9sfhB4P231L38zKhpMjvjxWy40kCwDvC+DTyNu7enHq20smCnqGSpqe8ijc
	 J1mOXUkV97C6yrmKSzF80DwI2hQOG3AVGN4zbkIZlWXdbmhSMu3Ydd4gzTlG5G+1DvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=giskj8uhnzb3mmuxLkXmud/hzdqhZbs1EPW9ZpXLjQ4=;
	b=0lFQWHG69a2Ed90ELkhiD2r3YpekcFJrM4nKRAXasmzFKouvpCKcdqzyJwxK34Zy9oen
	 dNKISZiL0yW7ryI/eI4CXs07lWADxCHCsEh+FuMt20a5Qz9eROXA9qafh5J4xkwDQ6/lh
	 05iTYNHH/tiwyHBeUQp+S9PHULWkv9LbdSEQSk1q47VkzbLt73uyaUUs494zVnWtpWVy4
	 jaCb7XkPVaBhaf7Ab0HxAhy7UuUE8QRQnp3ryASAWmnO2qip3JBTquSDC+JQKQtfxs+UG
	 /vzaeZNE+aJuUD8envkBB3RJCa7OTf42QUZALSfgPn3Qg8tE4KEFlfEPP7I5GWT9ZSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=B85NdbS1;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7F2606A31D
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 08:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E7F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=B85NdbS1
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c521de65d01so111208166b.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 00:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796977273; x=1797582073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=giskj8uhnzb3mmuxLkXmud/hzdqhZbs1EPW9ZpXLjQ4=;
        b=B85NdbS13c/91f+1ZiS6C9pgQkFD0cWQ1iHJ2IDOUj5iXKNZZThoRQOnK19c8hjIPd
         y4M92zWFT4BwRvqVBkGJotxXoea5exKVsGQ2GerbKR6PcZOdo6PNVJsyK1rRY3Qhhd4X
         iZ2EZz8GZ5PAszWbVISNlRDupqcZJCCZQfNFlJJYqUgGNaBcUi/R7y52KomoKC2au2qW
         YeWPRlicph30IQMNibnEzxAhqHGU0kumku0/D+DR6sczMakbXNbKgREofHY6jD0Or5sE
         bq0lKAOZBgm1GL9RfGYoNuxzSP5uNFxmSLVOhNsm58IKqJQGjh8yr0OqmDU7Ny0GoV8Z
         i7eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977273; x=1797582073;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=giskj8uhnzb3mmuxLkXmud/hzdqhZbs1EPW9ZpXLjQ4=;
        b=JIheiJ90EZr8O1fGQcuDu3cCPfbQ05P6MtWR+d3Z7ooxX7xJvV/KllweD5ydjlU7uP
         3UMlLFCtjdkPGUVCqqb9CUZRzi4dSZzxMOOKUP97HaW1mETLfR1AYaQVdMkeAdpUuYDA
         LAeAfF6+EU/4U4qTjvlLqX1zrlWJ2Mo+fGr/9BHr/df3wifrsWPnRu4wlopFBRZTykqS
         ryxzgNZy7UcdU0LQoiUc6/DGc4ZSrsAy0rq3sSyB9V/+o+MvSCtN1EQl6KVnVKPOUNWM
         1oQTFFcGhkBG1y57ADxJG7JY3tqIx5EgwTJkhkIOuE09sB2VVJwTiRAjd42JIWhHNgQf
         08Qw==
X-Forwarded-Encrypted: i=1; AL+hErH60p/YaIvtybJ/Et4CbSfiBnPkTryZq8XezACaVUiVGA2ONQma/W9FUWapjjL5OroRfu4VLe20rxeky5ZV@vger.kernel.org
X-Gm-Message-State: AB4q+uFu/m9HXHtjhIN+BUZHScZ3ClquwAlkrDjV16CkG7AgPU3tUs01
	6AZkVqZXZ9BijiaqhUmkno2qkzbqFF+cv9mfMZeDX1dqgYkazuV/nLMi2xZmo9LcF9Q=
X-Gm-Gg: AZFdTZdgJz08ud/RDBSkQEzKlYVRKlqB7iiUeAPT1z/DMjJS1r+A9K1MQx0vuyeKBwn
	vPAdiqZvw9CnvDUERpdWgKkdXSG5f22r1eAM4V5xxzKxGZ6EgOJMAAjgCH1S1BzZsdsCKZ7wc5f
	RKdvFnPE8E78j/GelMIrF0NEtVVnpfMz1UhuuWisZIMRyYu8zd92Uuh+Jaqa9irXlEWOmdAW9f3
	JWSfztZGlw8ZLqS/4ytznhU7q05XGUO1CpSLzUo7FqHq+vmlzdh6hOjX1pGvvFqzveGyYwofjaZ
	n4W0rf+swtcnoXJHkKr68LPe8g+ttWuXlBMxQnJ61rlUyD52TD6JJMVjU+XKbQ2NzIAyvKFZ/K4
	b8/1/UjORGEvI6i52PWven2qP8dO6CxZyyLvs5ICFwNuTAoFUxalHMmLpAPyTcaEC4zTjx6hOP3
	/rf5if5zq5jv2Z7m+Sc06Hv4KJj60A7FfYr44nY+gS0v1qIRp4d5emv8s3TYCbQKsc8TIxrQ5f2
	ue3j+q8xI7TRpF3cXwpT6ci+ZS9QJcwmTiHMdRI/G/5KjaggxWYn5ZC9uQpSB+kNTq/8fgGd1Sa
	4qNzR88+HGwKZ6jAguB0VEzZTDumsDlMOiIQ6enPirs=
X-Received: by 2002:a17:907:7917:b0:c52:4ce6:5e58 with SMTP id a640c23a62f3a-c55d120a3f6mr113830966b.38.1796977272655;
        Fri, 11 Dec 2026 00:21:12 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f1f781d5sm1167198b3a.28.2026.12.11.00.21.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:21:11 -0800 (PST)
Message-ID: <01b06e75-6091-49bb-8033-ce5193b4336d@suse.com>
Date: Fri, 11 Dec 2026 18:51:04 +1030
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
Subject: Re: [PATCH v3 2/2] btrfs: always bounce direct reads for inodes with
 data checksum
To: Christoph Hellwig <hch@infradead.org>
Cc: linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-xfs@vger.kernel.org
References: <cover.1796772463.git.wqu@suse.com>
 <ac77b66a63b26aa60f72ae19f6be463bc5a8c7fb.1796772463.git.wqu@suse.com>
 <axuvXblif-Fyx5-p@infradead.org>
 <a7acf7e3-88c0-4a22-88c0-408b7e7ff877@suse.com>
 <axuxDX4gIIGV7qpI@infradead.org>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <axuxDX4gIIGV7qpI@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/11 18:45, Christoph Hellwig 写道:
> On Fri, Dec 11, 2026 at 06:41:42PM +1030, Qu Wenruo wrote:
>>
>>
>> 在 2026/12/11 18:37, Christoph Hellwig 写道:
>>> On Wed, Dec 09, 2026 at 10:01:53AM +1030, Qu Wenruo wrote:
>>>> - Always bounce direct reads for inodes with data csum
>>>>     Unlike the XFS lazy bounce, we can not afford a false alert to
>>>>     persistently increase the error counter.
>>>
>>> So don't increment those counters or print the messages if you know
>>> this is an unbounce read?
>>
>> That includes the buffered read.
> 
> I mean a speculatively unbounce read.  Easy enough to flag.

That can also make the performance unexpected. E.g. the extra retry will 
definitely half the performance randomly.
And this is not that uncommon for running Windows VMs.

We're already paying the tax at write time, I see no strong reason not 
to pay the same tax at read.

Yeah, try to unbounce the read first is not a bad idea, but only less 
than 10% perf drop, I'd call it acceptable.


And this is all done inside btrfs this time. Unless there are some 
planned changes to iomap's read bounce part, I think both iomap and 
btrfs sides can be happy.

Thanks,
Qu
