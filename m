Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798260416;
	b=0Gnv6o7D3ooAiDA9x08t4I4ld9BRVcMVj+MuVv4nXxYfyxfXbIGmB6I6U5tkMQpAF6ax
	 xcLFi7syGWt27koMdnN3RAPAHDC67v/7QdXUEreZCqWA16NfySOrd3IVDYb+OeQ+7ctsK
	 4NtxPBRt6jNtXCjQDnhTR8WkF9nzVjG47+0HiEpNK92eJQOQA67vduJx5JqggjlOknEF5
	 7bU/Yx++v1XqpVJuDnneRUO8vDDZAKRCB7ialLWD9el/6UnV/+YnAubg1fNLCgPysPP3Z
	 IbojCTfnP2FA/9IyYw34hl3HBtJNblR6lZNRDUbefHAX78ypCdG5f4jaTC1FEAu20pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/EhnF7XRtYZAKx7LW3sV/ow8PcxVjamSh//EpOU4Uto=;
	b=pW32WjH4KqJsvjasK4OPrzZnrb89nqcNP+6AIE2nmDn7wEwnw5mdk/FYaqmrVo34uIqt
	 VvKhNFkWyNPK3XXptn7kH5jSuNRjgbuFBP71r0E/d0JxlGr3tjXtCuHoKPzO8a9eeYYfp
	 SsS5L6rbaRBLN1wfktM4FSmF31uIeBsxALCtO3cBijlYqJnmBX/pf6PNBiIBuFH1cNRjc
	 GjEPgNyjoUlDGAmFKSlvv2vYoKMt1rUlCMgvjZScBQbDWE+kAC4qNeITuDYuZSIB2ubnY
	 +ZFiX0S/R/vtm9UJ/4XkEDSWTb+PLCZvh5qFgAaCrjxoEClmuB2tjrwzqYsS36fyeFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjlIc5of;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B2E0606A320
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 04:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B2E0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjlIc5of
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a2a394335so5149304eec.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 20:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798260415; x=1798865215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/EhnF7XRtYZAKx7LW3sV/ow8PcxVjamSh//EpOU4Uto=;
        b=sjlIc5ofCYuobd7kYy4TAm0yhWBM8hVuIeZN8edOZDY5HNKa/2xkzPc9fBICkHCfBh
         cNkQbE9G4W1hf+Ym4i9+2t49XwAOlvsg6fu2zy7cAep6u77X3LlFb4weZv5Zuzud/DXb
         QQ7ebEfMmqTcGzvLkaN51OWOtXxaFBCslqdwfKfgTrOWgavWHM0TqRQHzd13ceAmIBQw
         RQj6LO57Mei11TkHjqUX9qKrvmrmgGEDQU1/y6VPE+t57YpmteVo+E5b0btb/x275h2W
         uqMN/ewlEyiVq5YE4WQzSK9nJApfQ81GQUJ5miQa3mhJkvXzhWAs285nWLz3uknG8nWp
         6hPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798260415; x=1798865215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/EhnF7XRtYZAKx7LW3sV/ow8PcxVjamSh//EpOU4Uto=;
        b=kKat6PWRk/B5EpcfE6aI1r+uuyRu7ezz7yGimO3gykwz+rOBrVhHNw915Zqun6Ei+l
         eemI1qQ9TQqBJRyHhoOFyQF6pEnZnm7/+a47VkARyphGveXUCjMk0ihBtg8gxbOCsC4W
         PLflvjU3poz7cC5NK6RUgJT3J3WMaelDNY2QY+1cS2dpj4cCwAiBpB9w0rNqGFRELQCJ
         kC0W8+nGSSK0uuvu01rMJEnV1DuuqftTNoKmd/gZmGOaGtdv4shKZXKjsO6FidYm+oFS
         gNL2iFZuVsRmFFaqXsO7DW/EduLY1Idzm/r/qfU0EFWG8e/P4KyrKKKnSR89TzLWyWDl
         rIpQ==
X-Forwarded-Encrypted: i=1; AL+hErG4HQmgqwIeCTpmCmd/s+nx3hEGUXipfPyle6qTYtXA/fUQ3288PVpQ+q/aoJxFBOFsvrr7rE6VZCv0VZgW@vger.kernel.org
X-Gm-Message-State: AB4q+uEniCvQoKf142J6QIyAreKokEKOQUGkKeslLL3/V+aSV9hhUvaZ
	EpXW6fxaHcQWiHCIQTXL8EuB7ewgB5JFOJiJN6hUl30CynBDDjk2XaG7
X-Gm-Gg: AZFdTZetMKCbkI+ZuM35AecA9JFmzaJqkGr18wRN9N6OrCs2dFlxOv2Hjcd/SZvAfFf
	qhqGKyOf0vOuRDEqZYjclOSvlxQo7jPL+sv6t/OBLGhP0EeJVtD0Si3WQunxLCd3QkT2w+Ma+Rj
	wdiqcqFPncsCeQ7UGhNrV716zriMAExvhLVD8QUxZCYGeTN9fiuL+G8Vz84yyLjaYZXvR3sikJR
	EQZazOivRl1aaS2MLphErsGUc/IvWX3/W9jWOIvnRMSQal7gkXnIIJ9+StnrUeKMXSW/1cELjuX
	1mKq5wwPbhJAzIdkDTyAvZsNsOaqApw3Ar0o3Thb8GSjMS3gUIZOTt4dOrOyYicKk2fvpO/03cN
	FVAj4E6HCChdAkG0+sQ62CTktRmz2i8XvdyWQ7y4/nlepWxDbaHbOIZ7Cm1vh4Be4x6k9wVbiwB
	gZ4ud7ho/Qu3h91cJuv6FGMYEyX0hmiKb/aydHt00HV5mN7c6+Cas9TPqyg8/e2wvZwbd9QI8+4
	QYp4rUklDkak1MedY9HjvT4yvo+QisP2yBd+bpEVoJ+PjTUkMgEnFrfZaGajVK6jmF4Tfllmgdf
	teJNZLWJG/1GIJoRPePeEeVsdzVnCSrKOXAxVjzbuIO3j7W+H9m1rsYO4PmbQTleT7YrTDUZXwx
	kTZCiCnV1GwPi
X-Received: by 2002:a05:7300:2d07:b0:38d:1577:6877 with SMTP id 5a478bee46e88-38d15778dfamr12580604eec.12.1798260415298;
        Fri, 25 Dec 2026 20:46:55 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm6992277eec.21.2026.12.25.20.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 20:46:55 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: mhiramat@kernel.org
Cc: linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] proc: bootconfig: Track the output length without advancing a NULL pointer
Date: Sat, 26 Dec 2026 04:46:51 +0000
Message-ID: <20261226044651.75920-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224122017.968448-1-xqjun0315@gmail.com>
References: <20261224122017.968448-1-xqjun0315@gmail.com>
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

Hi Masami,

I checked the original commit. It introduced both the call to
copy_xbc_key_value_list(NULL, 0) and the pointer arithmetic used to
calculate the length.

Could you please add the following tag if you apply the patch?

Fixes: c1a3c36017d4 ("proc: bootconfig: Add /proc/bootconfig to show boot config list")

Thanks,
Qijun
