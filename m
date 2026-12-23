Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997787;
	b=QEumcPNFXNrmp5Q1GlTBZiqgDLC6G3TYxd5SJkjyqHINimrtanaOhy7+fTtzOUdNjFzs
	 9l4hDFck7MWqoldHsLV+uWw/Zq3NayQ3ku8+TiV9nzyCYKasgXPB1cQHuol2ZJh0SSBL8
	 gr05RIsrum958+kpHnoePUqZ2ZmJZwZv1bhSM8ZLdW1hxfegUz1bSQI/Z3CwWkodW2BUC
	 ziHSxxJHFPxB7nQSvdyAnwUSsndcoRaqdElrR470ni4HPtL0z4cgx0961QzgnVkgn4GIZ
	 AScxlQnpy7xnI/4ArhyoeU8t1LiYxkCGWYGwRFWiVVFRBDMcMlCf+Y5LU1oaiCpzeWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wAkvfmAVuRk5dtG7Sk4JqHNxNNW0teGsZWdishsh60U=;
	b=fnRBHvegHPqnQyPmzqzt9OeFCnK9rIdkJUtdPohNr6ZMbHav77PKUIL1hV6eh1FARryT
	 7xmeStrnydKDaU+JYOj68vEo0Y+yGE0C8ftCcYhM1YoCmzwiMpJaO99GO/xPbyPfa7x4c
	 mm21sVw7ZoNyAyNYIEWXhdGrggWcpx+EazMPHVaof7jSuptWMtjJGNMMaiqlAfDkVMsmo
	 tt3EIbp8MRAeiED1gWuOOvc2FXlxzrhz69ZYcunBtZHRYSN8ysSjCvwM346JLqCQSCf2l
	 HlO275E+pMT7w73k7hCL0sVUPAjivmCqygTijrzLnPdb7MLHop5nCCly5miPkUIwq7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFYbYx9H;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1ED2606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 03:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1ED2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFYbYx9H
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-952e8420bdbso131108085a.2
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 19:49:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797997786; x=1798602586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wAkvfmAVuRk5dtG7Sk4JqHNxNNW0teGsZWdishsh60U=;
        b=XFYbYx9HOM4cvHruT72JFE381NqivrGLLMOsMDkHtAS88dE6v3frUMm/bhbk/F1hzK
         LDS6Ku4I2w6o8iT8SgPq1eyrRUA9QnBpXPc8NCaUqNDZZZytDRy7J0vhG2ghjnt4la/O
         VFxewR6kltruY/yXD3QYLCa22i7RLRCgn0deqrdlki5BpYw0/m9RsDvElSJXWWvXE0VJ
         9SfeZ3Vb0VmRIq54M5EtAZB8PlT3IwUCSzsqlKudnL21ztkAfP5MoWqMmh92oLdPOcVR
         XX465F0yW4zx5FfBvetAgenEIr2Ba5R2Ox6+OTkgTC1R7enKu0dS8KtmJhjL82EclbtV
         uFVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997786; x=1798602586;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wAkvfmAVuRk5dtG7Sk4JqHNxNNW0teGsZWdishsh60U=;
        b=Mc/BDsag51OrgFeeB7y8hVmsd1yC6APr98KceEYdaMRTWPdQX88E8asWlX6LGnWyD4
         68CUPkDrxEnE0/UBfzI2lO1rxIp80pgQozDjaSA5+gSMvrrCvsHfinUpI/saRtC+9Gw1
         RCsyFhsivuIiUUmoOZns4s0DjvMfzPmPUQHBIFp+4JCvZsjQwLALrY01MASZnkmIcUKm
         Ww5AftALkdwlbWoem8WeNfvHrbKpZyZztwmHOnReQm0IvCv6borAs7fFCC1q03so2YZI
         p1tUjGIcfS4EtderlpF3F1j46/bhLISjnq4JWsU7aAaYP9kgGMZ3vkW+bs/0UNWRm3V5
         CbLQ==
X-Forwarded-Encrypted: i=1; AL+hErHqsLu3gOCiqoTZvtEnABzCeuC7EkGmCAoxhX+rXlkG7NOYqxHLePqRl0yi119SR3QzLuzeBxMTLOYZykTi@vger.kernel.org
X-Gm-Message-State: AB4q+uHLmUNREtfbPU2SmFs9RzYVUqgFaaQE62Z7Yjzr9DTF9WvEE7Hv
	5sk5ep+HBzkkwpVbVkcbv0mxvtCaJ41mjScG2F49O5Htoumt0scbvZyN
X-Gm-Gg: AZFdTZecdZvOIw22yRWkzuDqgViiL8LtKLRHmzAmOpxmRwCFZNWb93ObtCO41ovQJBr
	uiDRTa8rs4D/InT+E1StpwaHZ8/lMl3vNx0L4pk1yLGHjl6xGrxdev2tzd4UKBdLXIWI0GPfgJ7
	0T08Meji0mseDXJlqdmdzs0MlDmAnci7GDK11UXUSucrtUuNdc2yJVXPrhq6wCB6bFr+07YCHop
	jTQKNPZIvXsIxqLq84nQZ+5DVsMhqcuWmCEJxL8D3TS8gD4JcL0EEu0jG+iIjW4wrvWzrBLu60l
	hyLnfjyELFROxJB2iZPUr1jVmUsBhhpNsmKd3AAgMqX/fJ2z5j908R019RioXn0aTcT8ZHKCzrB
	PW6DfQp2exGNin+0VDtpWy2woK6lJDz6LzXmUhdfdd8R8s3M1t5u0913PU/WrZPwKRwcdvTRE4q
	9Mvu9XIn9hafd9dgLnUK0cMnKGZyQHCd4suf/ltq+nHE+ak4TeXr0eCa93qpI3VtC3amSqjoQeS
	gI9HeP0njKsiiAYhdAH1p8u9j60+SiJ7iedkh3FEri/DW7umX83NZJwnZbZ4OL9xuXVO82r1hx5
	itw1rVpWHdVj/n+oXDQqu4dDEataHOt34QfU4j0qBLE6Ubty6EqNU4LtNgQ+SjofeNzF7HTN5yw
	Q5Y78dEeNNr290XHX7BoFQX/56N0wwEYyLmw1jNiHRWt87kfUYJ7O
X-Received: by 2002:a05:620a:28cf:b0:94e:ec0e:b508 with SMTP id af79cd13be357-9562c002ba5mr747987685a.22.1797997785816;
        Tue, 22 Dec 2026 19:49:45 -0800 (PST)
Received: from battlestation.localdomain ([65.254.2.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522e35sm952376785a.24.2026.12.22.19.49.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:49:45 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: zakinko@snowrabbit.org
Cc: almaz.alexandrovich@paragon-software.com,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	shawnq1@163.com
Subject: Re: [PATCH] fs/ntfs3: drop the mapping pairs when a file loses all its clusters
Date: Tue, 22 Dec 2026 22:49:42 -0500
Message-ID: <20261223034942.355841-1-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223-ntfs3-03-re-varone@snowrabbit.org>
References: <20261223-ntfs3-03-re-varone@snowrabbit.org>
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

On Wed, 23 Dec 2026 11:03:44 +0900, Showta Ishizaki wrote:
> Are you planning to send a fix for it?  If not, I would like to look
> into it.

Yes, I am working on one. It lets ni_write_inode() write the base inode
when it is called for a stream. That already saves most changes, but
fsync() on a stream can still miss some of them. I will post the patch
once that is fixed too.

My patch does not cover deleting a stream. Shawn Shao's patch of 8
December ("ntfs3: mark the base inode dirty after ADS unlink") does: with
it, deleted streams stayed deleted after a new mount in all my tests.

Thanks for the quick v2.

An AI assistant (Claude) wrote the fix, ran the tests and drafted this
mail.
