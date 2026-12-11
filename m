Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014062;
	b=1kzn58Wed1hKjyS1v0lIDh30k5C6D742Z62LG9byj3XRRHFBhODrFl+3JrCKNJuTuwC1
	 3O6KXJJf7aWhw9ZiEt4f1qVuuF5jv6cCRnWnMYQBGosUGqa/3cQ9QplcjmPQxjR/Hiaa9
	 bA3UpneR75IfB87CAFRPUnrJW1l9WBn1CG3Kn9e5uVwK6ZEeFNtiNBLq5lq8D/21z8FHE
	 rqZzPo0lSiJL/N0hBssoT1aKBRUtI6g7tmQ3hwbQyAKOUEkeb3QQ3othaljA+7bYibnt6
	 pky2j5P4Si3fkSEQlYmZ30mNPKaNNUBkUVdkvTYsKQHIlx/Fza/3tVMByblrp5wev9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=KvN4rHbRPIjHCEqiaZhfN86/BtNb+lTsDWICX47nHuA=;
	b=f46YULKHBg+KX7EsEKN8YsPL2ATolzJtdqff7nYrkQvVml29TS2d0P6DAXWrWcIiunRw
	 mC/ApBV/a0lUgQQjgxI+r9DWq2PowOXFyam98khCFOmPE030zDboNCvoYD9zCFsXi5MlI
	 NTozATHP/f02nCEqo1q8Z0Yc4QgjN+F0mN6BMkZy6lu5bnioGYwb2pW0zonW6JLVNsNCQ
	 MTANb7rsBIuuS/uFd/ceDvgsdYlal3J3HR3tzbAx39ayhSf4KJKZKCgW8xEroarCnfeen
	 yDHZ9OJh6X580Ral5IRMeO0+V6hX0TpNgoSg4AuaePT9qrSo/KlPrQ1rODJgtztk9Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=v+8CRjmu;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A6A606A6B4
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 18:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07A6A606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=v+8CRjmu
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67dc7eb1442so1096584d50.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 10:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797014061; x=1797618861; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KvN4rHbRPIjHCEqiaZhfN86/BtNb+lTsDWICX47nHuA=;
        b=v+8CRjmunVNnrvlYB/aC3SaRJAK3VejvIwYhsktazPUEz2uoZFD6VfghLAhsFqZMVe
         BembqlHdoKl6//R2y+aKb0Ku4gnGE0skSwqR72jQvMQDpLIQ/Arxo+msCveXm+ZpocWq
         6shDV7JywWmw615ElWAejJyPQt+BiGM4e/PJU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014061; x=1797618861;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KvN4rHbRPIjHCEqiaZhfN86/BtNb+lTsDWICX47nHuA=;
        b=WvBg1XZZRgGSKBJ3i1xcwjfPkJMVuZPbAMUGzeV3qoTfQxiFemxLNwdbYYzfTAU6bd
         +LWGZGbTuzATnVcfVvVEMTHPi51oZ1pPAroNda5RWLW9k3a9MtObyB7bi+pH+Iy0sHUU
         8dOM3k06+ZPkQssDg8Hs/q76EnU+A+FYHDnzGqzPaCWL6UeozxwUz7yVDoWZ7ipmAel3
         bxo+Fh50nvcmEoFoNNCEuQoLoJbhjzIbtfgmyjBwrfmgQ0TMYm7b74Cfy4xIzN4HYYbl
         n5Sp7tDqy7tI31vpQaMVrq4Ngtr6tWdCsHeFUfRZTnsx/VQK5sS19yzfNZYP0A3UWBq3
         COPA==
X-Forwarded-Encrypted: i=1; AL+hErFotiF7APqXTlRtG/3J7kHqSGgpiG0AeDNjKOpFmNti31GEWE53YfTfjNoSZpDKptb1XFx2OWQ/BOZ5Bbyi@vger.kernel.org
X-Gm-Message-State: AB4q+uGzrCP6VqDgl0tTtIY69PCGk4blXPXO3N2oFo6qfm0kyMVw4Mf5
	71qB064sERcriHDIH9lJrk8yAzc64umCWQnoduxu6kWsADh9ViUkabJWMNb3vpjDGL8=
X-Gm-Gg: AZFdTZdDPztxVrhB49FOKbKIQ+NSLg0URMd1bIwKBJMx958epsTcyc2X1gzKH7rFBNR
	rGy5s+4PbswnlGgKO5sAX52xmnIr7rWa3nwqHvySoFx8EfxwZrnqwzXUF8yAbzxI6AG39vl54bE
	Mp0dEraf13jMzlU3griLBs2jooMaLyspvWMHppgWdQqoyzGlqjxOsBK3f4LNfD2KcJjL/aiqnA7
	qLRsWKpBM96JfzHVC8mCN8u8o4C1i0Rypof/fYEjFenHQgsbCMFu9XHo3opcebRtvKjRMkI+3kC
	ocT5/Ee0aZdTYJZ5LfViq/YBMkla3I9FjHyDw3fAyCun9N7ndxilJykWykTsVDuon5IQWG+p/bg
	mTZ2qiFrtOIuYP+ZdkcHbRfskeHApunstVQxdErcedUAmN8llNdSe3+1iZwzxenkl+5G1gvvgT8
	XG/Fbdd9iWoRdOviod+UU+DLWXkP4ENMbsPc0H38RxEwsNoh+smhPXy072QDnpyUiXGceFhiGc1
	NZSL6wwzqntaRnH3Hhq1FBKCe+qJMQt6m7sW//elN9EReo3jW2cDYP+zo0QOE5/L85Z63JmDdQM
	nhLEFIrtp+wSa4BFDAV0ml30VXU24btFFrDXz2vS7nPQm3a4O1U8EKw+d1iHEuLxEMPn8eyrFk6
	b+vlOoux8tEycuY3QlcfaIvWtqU8+stsE3R+6UgMBJnx1ojx7EVLIyZEs6Y086JkUq4WnVe06Fs
	ysPv1n7wIfUhWUcl5C1x7CrxD5A/PUzH+qdWb+4c6X/DKtoh2QkAI9FqCGH4kSod6glk4xUZ/IF
	z8UDOnC3TMwM381rDM=
X-Received: by 2002:a05:690e:191d:b0:680:39ea:8d15 with SMTP id 956f58d0204a3-680500aa12amr2330104d50.23.1797014061118;
        Fri, 11 Dec 2026 10:34:21 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050b98dc3sm1573599d50.22.2026.12.11.10.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:34:20 -0800 (PST)
Date: Fri, 11 Dec 2026 13:34:18 -0500
From: Chris Down <chris@chrisdown.name>
To: John Ogness <john.ogness@linutronix.de>
Cc: Randy Dunlap <rdunlap@infradead.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Petr Mladek <pmladek@suse.com>, printk@lists.linux.dev, kernel-team@meta.com
Subject: Re: [PATCH] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
In-Reply-To: <87o6asw4dr.fsf@jogness.linutronix.de>
References: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
 <871p7pzbn8.fsf@jogness.linutronix.de>
 <6acc98a8-c73e-4a76-923f-8f6dc4a7bbe9@infradead.org>
 <87o6asw4dr.fsf@jogness.linutronix.de>
Message-ID: <axxCKnYrJEtQwOHe@chrisdown.name>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi John,

John Ogness writes:
>I would appreciate it if you could also fix this.

Sounds good, I will send v2 now with this and no earlyconsole.

Thanks!

Chris
