Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849577;
	b=IVPrbKYNXOSeym1DzMcgv2ph16jwZ8+u9T24a/P3k7hHdpdwroE5V89KJFj4gD6ByIV2
	 kOpNrl2wQv0wWQwh5nEL7X7ctLf1UHNhMa6GaHDuoSM5kAsQjzHy1WD2o45yQuPBQAHOt
	 98QMH/fqMYX5OU0N1E5u7ahYRq5cm8jc2KZrHlL23vVmL37NBlPIDuOmcs5TsRqk+JglM
	 Df6aN9dfw8HVKbxU5hB2WJ4y0TAprtGrAu/L1h55rhzZR2ZHuieSGSxQg4jlAYuwljqvc
	 0fZ7NYmGLZTVWf5/UypFWnus7B+ElcLlxIs9zvD5vFttbdcbZxXuvQ52fTCIHMr4YJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
	b=s7JcsmPQaklJAH0DX974uJL7iPU69tW9szSlA4Syp5fMN1P+D363A2g4MQWJVTbyv8Gc
	 g6bEUMFg8w6atH31GxLUZdItvkxD0e6PbSxzAPlUe+NxefiV7SBH32EKb8dYxHJiZQGHZ
	 PU/uTwgUc59gSt7vPaeCuu4pMvRXFmdklLUeYy0FjKd5ASJRPMEO1GOiz58YLnYrspEI0
	 sRxx85JeUaitLNG8Q0yJUhZNrC7/e7U40QEGDMynNqwjNjw2Igk01tXnJIpanpsclmt6Z
	 Jmncbruc1c11ZP01+8QQ2EY4rN4bU6BHQeP0joYcy4Sf/yRAr5xY4MJaSUJ5MT/nEzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei6VN6te;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E32C4606A688
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 20:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E32C4606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei6VN6te
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7777fa8f1ccso472534137.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 12:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849576; x=1797454376; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
        b=ei6VN6teZqQzEGmRL21VlQjZT6EM8MswN1/YwmurYP2U8+xR8qDFKzftrZngAcVvmI
         3tnvLkCKKdY+aAI0vUg6+ojzdvGpjwROzQDQ4vtPhP2n+Qv5+5a8q+ek/jKragwDvgSj
         8nOrPVe00+7p9cC9wCI4mRhd1LNrKo377ncVOmEK5i3XoNb59j1svtqzFyAYlydDMoj3
         smek+KCDGqrUYvPFhrUeqR5BwY6bAqMCMLEB/Xxhskha0OKbVjcUs5biZ6RDUko4PpUR
         apNnWpRPsubXzXiuZbW1QpN0OgphzevUB3fVLjuvC5bI77qlyB7qoJvlhhHoaYViUPYO
         Aovw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849576; x=1797454376;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
        b=O2zvetcf7lhxoTjaKmVvox4lYts781hcVxEO6LXGF8bvoc+J/tl0Ntb/5bpDXijBv5
         Gn+Bgr06go3fHJmURMXBBcvOd9ba1kGkaPfqFWvU5NnZIZ3D6HkY/fH0rjAQITryYJpi
         j7mJh9lmJf/wPEvQOBpBe2LnCfSN8qYNNanzzY4XKQdjjM/9UrbBXxXhUyWJxrnUdpgR
         fBI/l7duS9EGOMm/lnw8C/oZTTPnyu/MzYUgyRj7rjH6iv0AhMtRKup7+ckj/IpgTfp5
         +wT9Hspu41AjXWpKTRfLZWITOj/kK3N68STcEiREpqIaBthZzwgR0JqT49sUM6VeCqef
         ePYw==
X-Forwarded-Encrypted: i=1; AL+hErEk1Pvxnornn7EtI3GZj0zGpTyfkPEyPxUZ+oHAql/TmZvHKVwaMGAzRKKuqXj3p35k+4kyOpsXVQFwuPo0@vger.kernel.org
X-Gm-Message-State: AB4q+uGwV+9ba7W0Gsjxdk+bjdgU5d6Ze9NqlPCNoCj5oSN4EGsdab9O
	yCoRkhWnvk0GEZrQ1nQIC/OV9azfGguHcQFIMqkYPpg/UdYiMF/FA5oq
X-Gm-Gg: AZFdTZeYZ/eXW4iECelkYydYhytlsO7VHXBfTIbXrK7HvUFCaVXhSX9zZI16E5PECIl
	empIXSix4qBRzabCG13rKtX1E6hPiTonFg+kcVUH/cQzawRg4NTVPu8iMkbBD4/q+THdHVoOOV6
	ALUgJGyZqnzGVNhFUSc+5Bom4KhAfCp6mxj9T1c5VxG0qNa3Gc5jxBrYoF5jOxKVOWUZcNe4cNB
	1TzhgQKFkUe90syLoTPh2EycKbJHqKldZkPl+67TUtOp21Ms0zA6TP0lATCUsBbgKhikSw+n3nZ
	IxD+5A1rILul43YphbZ3hoWar99tHJKIrMB/sEjle6iSpeZvftI1ygeK39LabFOJFQgkR3bl6oG
	OXhiOaFUZoPutD1/2HyC7FOt3mvTeC2j0hQLn1WLsbIft95AtMLVQYvTQYNze7m5H2pWpV8mwuB
	rE8ZhRgNJwv39MZodYaqNgqczSPOiaR7/O3LWtIGnbNqmRAtfwOJLHR2iNLr4YGLI7RXjq/25GN
	hp72sGm3BzHckaZRSkbYAA5JK7QtzGc5GU1KqWm/Waabg+GNshvEjY7DC+AZcM3LG9MiK2Clcm7
	oyULdNvkSgB3d/gnXYc2RNVWKEUCfNui5rf6M7oBrTA1Yicftp50gvQuqZYRrBA4OUxLL25Xw56
	mfjKtzeA336/vcc7qb/jUfW4ln0IQPDWcjQ==
X-Received: by 2002:a05:6102:390a:b0:7cc:b162:ea33 with SMTP id ada2fe7eead31-7db48f7e0e3mr1788188137.27.1796849575691;
        Wed, 09 Dec 2026 12:52:55 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4851d5f6sm1290768137.7.2026.12.09.12.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:52:55 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 12:52:52 -0800
Message-Id: <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
Cc: <akpm@linux-foundation.org>, <viro@zeniv.linux.org.uk>, <arnd@arndb.de>,
 <seanjc@google.com>, <pbonzini@redhat.com>, <jmattson@google.com>,
 <axboe@kernel.dk>, <chleroy@kernel.org>, <david.laight.linux@gmail.com>,
 <david@kernel.org>, <chris@zankel.net>, <jcmvbkbc@gmail.com>,
 <dinguyen@kernel.org>, <schuster.simon@siemens-energy.com>,
 <dsterba@suse.com>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <kpsingh@kernel.org>,
 <matt@bobrowski.net>, <peterz@infradead.org>, <mingo@redhat.com>,
 <acme@kernel.org>, <namhyung@kernel.org>, <rostedt@goodmis.org>,
 <mhiramat@kernel.org>, <linux-mm@kvack.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-block@vger.kernel.org>,
 <linux-btrfs@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>,
 <io-uring@vger.kernel.org>, <stable@vger.kernel.org>,
 <martin.lau@kernel.org>, <yonghong.song@linux.dev>, <mason@kernel.org>,
 <ihor.solodrai@linux.dev>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, <bot+bpf-ci@kernel.org>
In-Reply-To: <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
References: <20261209163830.476066-4-jthoughton@google.com> <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org> <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 11:02 AM James Houghton <jthoughton@google.com> wrote:
> Thanks, yeah this is a good catch. I'm not sure if changing the return
> value in this edge case is a genuine problem, but I'll add `size == 0`
> checks (two of them) in v4 anyway, unless someone tells me not to.

Pls stop acting over every bot comment :(
-EFAULT is fine.
