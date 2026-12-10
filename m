Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922864;
	b=Y6h/MVdw/LyEOfKoGmZVNuABTMkPXyS/MID42NaKB+ADVnjlfhubCUynKZl+4l1K/duK
	 EEmpKXbZF9u3x9Wfs39sVWFWH0vg4F3/xCxCcu4PdmccXHZrJcRv3ViYP2Ejsbe8WDZIk
	 /yO1Itk5k/iyK+DGh/Zi+HBJ+aus+fQoqop0W7vg/Y2m92SKGUG+F08gkH1k/mVdSc6+e
	 HNPyP9crNo/CDC6HlomwKQi/5FOKTsb34X26CNna+7ChmP7jMV/xtBhJzgeesv8KqXvql
	 0xVsg6VZUQU41tej60DE2VT3zWKOZnfPc6zyo6FXujiZGbXWBrj//nA6374IlyyJY6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922864;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=dhMyS4ucGHTCKMND/G7MdRes9FOHpJxldCI23Kjo8WQ=;
	b=GsvH1J6nMQ5C8EkUYr2Yi/nL0h0kUUkYj8H06N4ImWhTSTGFBWU48RrUwQBZ/rqyWqt5
	 vPAXLDNJi+4S6sIhue19QEPcoSkMHKwY/53PMBaDsczOIND6IkmwsM29CcMAsg52PL2IP
	 fyYbIyjcQJeTZXbkP1fguW1Q4KXGQsB1KWUOY/PAPJAnKF60Cs8bDIrYnykg0ITN/WiJU
	 QMbFNCLdAgGSZuqebab1RuIaIbZKbxUUlUBmo2567/ip3mMAiwaetdxh+ngpwFMaMUb0X
	 R7FLNoAlCKahVmj7Cs3+P6jxq5uzn2Nl6abBMlMQ8KstaIa8WWWO3LpjU+HnCuIjcDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IkVIVxJS;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B82606A31A;
	Thu, 10 Dec 2026 17:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B82606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IkVIVxJS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=dhMyS4ucGHTCKMND/G7MdRes9FOHpJxldCI23Kjo8WQ=; b=IkVIVxJSNjW9cR3wbS2DXAAYuw
	5v86t8f7UOF0CByRDWAom92u02AMMkPjwq1eCjgHK6Aj6JHvr5wpbvmeRWa69csr1pkmtiedLSW0C
	3gfgmmEmL5S04bQ34kLiLl90QjvGmdqsMhY1qE2XURdKbzF4Dasrcl3xMRS9fOgSrDDn236RmPhHM
	Vzi0kM1OpkOIdv+sbkBmJN6I7723Mg53sZc6PYbi3UOhsQh8K9tW/241le1VEm5UF0GkjBdN3F9l3
	hGkRXqpwLKQ4vyNzQ4ouvZ+Zmkw5Tyu1bpGhH8jqfyRpRxWBX23JZYyvk6BMCDkiSWvTKXVpyPIVy
	c1eWLjgw==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhip-0000000G6pG-05x2;
	Thu, 10 Dec 2026 17:14:23 +0000
Message-ID: <6acc98a8-c73e-4a76-923f-8f6dc4a7bbe9@infradead.org>
Date: Thu, 10 Dec 2026 09:14:22 -0800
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
Subject: Re: [PATCH] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
To: John Ogness <john.ogness@linutronix.de>, Chris Down
 <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Petr Mladek <pmladek@suse.com>, printk@lists.linux.dev, kernel-team@meta.com
References: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
 <871p7pzbn8.fsf@jogness.linutronix.de>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <871p7pzbn8.fsf@jogness.linutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/26 2:13 AM, John Ogness wrote:
> On 2026-12-09, Chris Down <chris@chrisdown.name> wrote:
>> Since commit c83a20662dd0 ("proc: Add nbcon support for
>> /proc/consoles"), /proc/consoles shows an N among the flags of an nbcon
>> console, but the table in proc.rst was never updated. Let's do so.
>>
>> Signed-off-by: Chris Down <chris@chrisdown.name>
>> ---
>>  Documentation/filesystems/proc.rst | 5 +++--
>>  1 file changed, 3 insertions(+), 2 deletions(-)
>>
>> diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
>> index fa7a468e8edf..7286f02369e4 100644
>> --- a/Documentation/filesystems/proc.rst
>> +++ b/Documentation/filesystems/proc.rst
>> @@ -1670,8 +1670,8 @@ To see which character device lines are currently used for the system console
>>  /dev/console, you may simply look into the file /proc/consoles::
>>  
>>    > cat /proc/consoles
>> -  tty0                 -WU (ECp)       4:7
>> -  ttyS0                -W- (Ep)        4:64
>> +  ttyS0                -W- (EC N  a)    4:64
> 
> What example are you using where CON_PRINTBUFFER (p) is no longer set?
> 
>> +  tty0                 -WU (E   p  )    4:1
>>  
>>  The columns are:
>>  
>> @@ -1685,6 +1685,7 @@ The columns are:
>>  | flags              | * E = it is enabled                                   |
>>  |                    | * C = it is preferred console                         |
>>  |                    | * B = it is primary boot console                      |
>> +|                    | * N = it is an nbcon console                          |
>>  |                    | * p = it is used for printk buffer                    |
> 
> And this description of p is pretty bad. It should be something like:
> 
>    |                    | * p = it is replays printk backlog on registration

                                  it is used to replay ...
or
                                  it replays ...

> 
> But I suppose that should be in another patch?



-- 
~Randy

