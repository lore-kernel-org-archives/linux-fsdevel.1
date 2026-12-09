Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860198;
	b=qtpq47gP8in6Tf91pfCYiqwrKhiQ0l4FTnoPw08sLsk76Q0kIHgepZIaMn6VNNv7wQ93
	 Vlr8KjzqdyYJ1EUXo/VQRC0kzssXTbeZFaVknehexhO89wD0mgQnujeqjuIx71Ft6i8IN
	 o5wccB3f7wgiRweMmj+MjXbJSV2ZM449UIbxoRKZ52LEIk+T2Uf4kRP/iYzBHourbqCJn
	 57Y1nUwwwfCdwjfuPb4mFzsX9cKWAfakalOxEw9paZKkQ7ViQN8zvxDuL8nZQfUu6Qo9S
	 QlI5k8pwdBMN4Xo1GixslSEDX/Q9FG/khB6U1yRnIs3qOxnhmG4TRO/4J4usXWoHVwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860198;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=oBX5VYJQoZ6bA2jAJAFTLYVlcDzc3ZWJjWIcTF+xCeY=;
	b=tIC7Q9eaWXvf+uDNULB25NuiWyrjwIB9OFuJte/dKrUcfMq3zYereBqmUfdZNOG2qS5c
	 JrS9fpfAJX07alZ3f0+DYfpZ0elEdW+p8e9vJGZG8QZvHuQrHHBPkn7QLoxX0bCfgHa5Z
	 51tSo1d2rqusOo+mG46YohxgOnehPNNGdqk2M578ONj4z/+Bcjwac5zPsK0GaZS0nXfCT
	 w3hEXMQgXYmrskRHAVTy36iWkF6q23/f45Uz5ZLLlj4AXQgswa5XlBgYZ7VCyJWi9jNJi
	 yeIsSv90aZA9vsdAybBqC3uT3ZQkeyKlViJAJZPyCvVBbYJnPuLp21eyUjvjE8c+woQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LhGbeUkm;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF72C606A31D;
	Wed,  9 Dec 2026 23:49:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF72C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LhGbeUkm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=oBX5VYJQoZ6bA2jAJAFTLYVlcDzc3ZWJjWIcTF+xCeY=; b=LhGbeUkmY5z7qV1QAmlst/nvWK
	Rm9cPRt/DiQwvXkxu8TeqpBqx6m2LTj+nLrNHB+1RKsH9UXkzRXdh7X52u5W8TLfmvloAb7nHPtKp
	zo9PgjQ1jkT01F7yUNAIDDmq3y+nvc7fs5Xg44DTNCMGl8rvG6By7l4fAseYvXACFkIv7uHtJ0TDX
	WdVPLrC62jyuP2kWJkhtq9ywU0ADF+/oidPX6ZM3EFGH9KTgvCRG7Crll+Te2q5T5y0MEmiNY6L5k
	tK9KVZTapOjIwXkCVuR3OBN/Q+0IOmpxUPf+bAzaQBwwjoIj+wYyIxyh5n8rUlRMX7PZ/ZJduM7UU
	Gt5fPAZg==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRPx-0000000DSjo-3Ul1;
	Wed, 09 Dec 2026 23:49:49 +0000
Message-ID: <85d42e70-d38c-45da-aaf1-6b9640347fb3@infradead.org>
Date: Wed, 9 Dec 2026 15:49:48 -0800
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
To: Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Petr Mladek <pmladek@suse.com>, John Ogness <john.ogness@linutronix.de>,
 printk@lists.linux.dev, kernel-team@meta.com
References: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/9/26 1:26 PM, Chris Down wrote:
> Since commit c83a20662dd0 ("proc: Add nbcon support for
> /proc/consoles"), /proc/consoles shows an N among the flags of an nbcon
> console, but the table in proc.rst was never updated. Let's do so.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Randy Dunlap <rdunlap@infradead.org>
Tested-by: Randy Dunlap <rdunlap@infradead.org>
Thanks.

> ---
>  Documentation/filesystems/proc.rst | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
> index fa7a468e8edf..7286f02369e4 100644
> --- a/Documentation/filesystems/proc.rst
> +++ b/Documentation/filesystems/proc.rst
> @@ -1670,8 +1670,8 @@ To see which character device lines are currently used for the system console
>  /dev/console, you may simply look into the file /proc/consoles::
>  
>    > cat /proc/consoles
> -  tty0                 -WU (ECp)       4:7
> -  ttyS0                -W- (Ep)        4:64
> +  ttyS0                -W- (EC N  a)    4:64
> +  tty0                 -WU (E   p  )    4:1
>  
>  The columns are:
>  
> @@ -1685,6 +1685,7 @@ The columns are:
>  | flags              | * E = it is enabled                                   |
>  |                    | * C = it is preferred console                         |
>  |                    | * B = it is primary boot console                      |
> +|                    | * N = it is an nbcon console                          |
>  |                    | * p = it is used for printk buffer                    |
>  |                    | * b = it is not a TTY but a Braille device            |
>  |                    | * a = it is safe to use when cpu is offline           |
> 
> base-commit: a0ead7121d71c55e27bf89e312f26903315c3864

-- 
~Randy
