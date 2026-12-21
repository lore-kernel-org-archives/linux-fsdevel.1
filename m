Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868704;
	b=Mqx0+qIzNe4akcjYo9842LCpHBeGx8dgDHxpZf1u6XvqwGi/rE7Jitjo4wGUJDF2k/N2
	 ASVUdma2XDsFHngG0nF8uwbg0EIqVJfUr3I0eUNdrXT5fkxPgfKI9ar4aWR3ed+w5k4OS
	 uObqIm8jLDipoP7Yn1Neh6KolFryrejw5VB+EjGyZ+VhLEBpITK/BFd/2EXCkVf9HiB1C
	 EJUlHZO0xO7/YWZ6vMrJW/mMfcfxyf4j7hi5FKXvYfo+ix/uzdWXt1RCrCpF0V3cTe3CJ
	 TVbO/dGy/3I6+SWrxpVavz6Xv+MNNYOLI/e0/y3TntpJe9v1i4vtqlBtntO2+AV82NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ITHAMN5xFzxNp32GypBDAJIJMZjr+NZhRXsRonvN/NQ=;
	b=Lj+9XSZm4O2fg47pQp6zYo3d1L24XkNP5on7Um/ICbedEoYURXEEvrM/7vPH5Nlimihr
	 cF6TCt6wcRSfjz60v5Qd5lqa2KfVGOon43HiPRMa7zwpCCCdcFenq3OQ8/6dSWEZZ4nEZ
	 32mb/Wcjmigeche2RWx1LeqrIWPtdnA+I3vpSuwiVw/GXoVA4o9qL1Y7HA/b+I7jsX/pq
	 0CwcFoNDAyaVWGxb4quWwsAC89oGsLg+M2tILGl0jWQDsznVPBojmDsr91O9JqnkbfFWe
	 4FKgq3/sq+imQtFFWedA/lTTzLWJ6ciAkB5BjiYJEwaH0JbU56CNkcpNQuERFWJx8/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1gAxzhc;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CAD606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 15:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62CAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1gAxzhc
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c56c646b924so389701766b.3
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 07:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868703; x=1798473503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ITHAMN5xFzxNp32GypBDAJIJMZjr+NZhRXsRonvN/NQ=;
        b=u1gAxzhctt/BJKdi5cwT3FwCAJi95Uoof7YUGWUWLGBoEbj/7EebnURVqRX+m0a6v1
         /+SRAZ1AnGgxISbKAZSfLUmnEM0X8w87QOCna+l2simHWYhadFUbcTPpzm/m1F7cDAFw
         aVMXjx94iV8B9rtnOSCwGhHZCt0T+O0yotyRDo9QpbiXlnuU/6LZOsyNHvJuqmBb+R+0
         tuiZIfk5JzNm2j26+5sXTh1M+i8/l2diPR8Ubbyckkg0LRASrRnPL+QeeFH0Yvnyg7IX
         5EjcQHSJuFxpYQFMOvfwhLbtm0BKnZhvv+wXEL58v53/0/QYXuP+YeskO/X7kxPf0sFh
         884A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868703; x=1798473503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ITHAMN5xFzxNp32GypBDAJIJMZjr+NZhRXsRonvN/NQ=;
        b=iaG7VNKHKjpK3NB8wluii7pL7HyErKn1Nwa99L8OGx2V1XuePZzpLiEYgYw9lVEBfU
         3UdXhyJdDgTyX9ndZHgBtEd4VzoFSp09FHU/Amj4PfwS3yBE3gk7gS/SDtuai/o2b8ZV
         KogBhUAzCIKBWllbmi4x29nNNqbzz3VrADgbdgUBothdhLqZM/4tj/JhD+r26A87dy4L
         Q8AJHWraRXFbVR48zEnfYSf8lBedo3Qh5KS8TbSQu01n+OIVWuB+5cJkL8A7pRea6MEp
         q8NgWvedv4JtVFUN+Fpj+ZRcDKsz9GQJJ0sX384ms7zcuzYtH/0rqLEQY61r6bcyrtn3
         /Qtw==
X-Forwarded-Encrypted: i=1; AL+hErGjUhNkiBlVqVXToMbpyf3JoNVanYzVbzdqO/v5EMxv6youfDwhxXelidHsJe+mNn0nP2qG+qLziP/IKRdp@vger.kernel.org
X-Gm-Message-State: AB4q+uEkVIZhu1GHGhMI6myyl7/uQZ6KSc13XCUts6WbxUUgZCehKgF8
	ONs5WvX2iyJARgE+3rHe+7ylJG9la/6K+wZI/+j9uRaDCjCBF2UvgXtT
X-Gm-Gg: AZFdTZcRVNz8O70GFu52K0dQXYtfvuEd5UTXAzWHMASzFOyO2KlhjTGJcGDLR4gM4HJ
	+LJDD0GkcNf0qSRPAKel9l6RhaOhQ6iHlFprmxO5F7QuKxwncFEAXxlUfGuSdcrXsBBkDhVdwa2
	6sePDR3nOQ/jjeYrfOwDN7Wwx8MFvJsGf3Bbv0Sz5orvpZx/zMq8QHnJDwa+3RHLslo+8wa3Fde
	JUOzh1txroS3QfGkWQ5xxOUvxS+RDqfpHRLaGAPIZjuWn34sruibRJVfdWkg8bFjTLqkZo5bkCD
	R3+J449Fn9AyvL7zOBMs0ZqNXMOK2G9m/x6rAIXXWWH//IMfqkgAS7+a05pr1akV02WM6YJIcC4
	fstbq/PHGBSAOuMzaarxjLsvTyP3rJXBVzX+RESKsAT5F/LATxVHoY6syUKChdA0GT6+teYRWI3
	bdbz0YZUNJyTUDyEnF1nk6sIw0oXQ+cvGKNjBkq5cXJ/vAa5P8rXKpZv08N/2OZBMENqU0fPPm+
	AfQnYxprWxuZLLxkT/HRFvHMa8RRkuSWQPXkFJucEtMnPld8ZUQpl32VgQckydvPTdE8IUc1Yeb
	VcjDLcJiTZd4Lj2nexxGpDU9tdOpN23myokRqH7vuNRe5mAxziduQjdVw8Fx83zwwLvi52olUtF
	8XDlxTy3Vm83EO5qOJxj+FfQLM+CZBbhFQaF1AJceieRZWLSkJ1zetetYyMdUdDP5W8OVoTfuyZ
	SX7B78CwrVcRCFMM8c98rusM8omrTVG82HaZ7QeKIutX1rFr/PkACWReteJCMJOyWj9Pf0sLrGu
	g1kxvQd+uH5x3REaFT+
X-Received: by 2002:a17:907:72c5:b0:c52:55ed:709f with SMTP id a640c23a62f3a-c599c20a6d9mr468689866b.5.1797868702655;
        Mon, 21 Dec 2026 07:58:22 -0800 (PST)
Received: from localhost.localdomain ([181.116.95.254])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e2fsm182512166b.5.2026.12.21.07.58.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:58:22 -0800 (PST)
From: Taras Yanchuk <fotofiles@gmail.com>
To: dhowells@redhat.com,
	pc@manguebit.org,
	ndokutovich@gmail.com
Cc: rus.roman@gmail.com,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH] netfs: Retry a buffered write if the source page was unmapped
Date: Mon, 21 Dec 2026 12:57:41 -0300
Message-ID: <20261221155741.58242-1-fotofiles@gmail.com>
X-Mailer: git-send-email 2.45.2.windows.1
In-Reply-To: <20261221153947.57381-1-fotofiles@gmail.com>
References: <20261221153947.57381-1-fotofiles@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Please drop this patch. Nikolai Dokutovich posted a fix for the same bug two
days earlier, and I missed it:

https://lore.kernel.org/netfs/20261219023133.45-1-ndokutovich@gmail.com/

That patch also reduces the chunk size on a retry, as
generic_perform_write() does. Mine does not, and the Sashiko review of it
rightly points out that it could livelock under memory pressure.

One more data point for it: reclaim is not the only trigger. On mainline
64d0b2eb8742, automatic NUMA balancing alone made write() on a CIFS mount
return -EFAULT with plain anonymous memory (6 of 8.9 million writes in 60 s
with a shortened scan period, 0 of 10 million with balancing off). The
numbers for "patched" in my mail are for my patch; I have not tested
Nikolai's.

Thanks,
Taras
