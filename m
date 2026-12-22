Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943630;
	b=1+gAepdv2NqERz2NhTmkgDijTcEA/LiNa3p5GL6LLXHxNZspFFSeLeKaP7VVVnuUP3qZ
	 VwyzBV2D276KUv4DP9f6pzfL4EWProTQZCPziW3Kbe85xB17RqnS1xTdEvt7Qc2I/I4M2
	 O91viUEdiMfxR3zgyK+QOwHqtQQc/XycGZwyzx/htOdK83d9bzUsE/7kTOhDgqaHrHNXE
	 NYS0zeEe7+h/oUfxYcDlq3sfjUJZ4s0jWCSgf8lIp+d8MX6cIXwHGXr0Z4bt6hPdkWPwp
	 vm04Ybad1Qd8ZhDYS/8vK/ga3qtDTh2IjEtYn+fodJjN3iMSPPA+QhDJr9G3u01Deuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yIWl0hOq3nCwa+ShozxNXLtSBChYaGq/T8XxTCRakLQ=;
	b=V2Rn/DzCGyBITpHLX6W7t4SKEon3jMHGe8yj4sViTEkzduistO1qe+W1s60dXUYSogCM
	 1h2y7qUGl1DF63pkPXR+cfHCnlBf/oASkpVRM5KrFqXFFSuNWxAW5hYdtbZrHQspuTI3p
	 gZx4X+PTiNflikrcfmEOasn4P2/giEGM8qMyR7J0Vmf7n4TApjKYDHh2pK6IKd7kcUUQ1
	 LeHL+sDackD2NUWzxVQcZ72IITc+V9YTiV75e01pxs9HBv8OWRlWdTkg81ApIak6DFFNA
	 oq0/EetHKQkXMbUiHHlGvy1vhABaFfWZ6H/cjRM0ZcKzPa3+leScAGhJYaAWEbI8Ruw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFM0nttT;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 022ED606A333
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 12:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 022ED606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFM0nttT
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c566b9e2899so128945366b.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 04:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797943628; x=1798548428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yIWl0hOq3nCwa+ShozxNXLtSBChYaGq/T8XxTCRakLQ=;
        b=tFM0nttT7EYZ/ZiuBm2uXKu3deXzpoXTUqyFm1E9alt3mFHFzWMeL87DVg188c9GZh
         OWeDM0gMRFLy3XH2eJSrvpFqOPrZA8xX4bCHrjwBA3YbMYL6f3uOx0/5kucNXWpUkTiP
         atrQF9m9FC1TZMueGf/rKmbPXU9X4QaWxEdW5g5UMmBiO030SIt4dqctOH9w3+EuVYOi
         IFwVw6LIEB/YQ7a+SnwdQh/vTbYJ7BAP+bhHKE95SV7qlFXet6XwaLNRDoJtD8q6paKV
         5qWSEcUOio1N77g3iSJ4gJGyggGeVoCM4E/Wf2l10VqHMCx9uTQ+ufPykf9xHMxhv6JK
         mCyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943628; x=1798548428;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yIWl0hOq3nCwa+ShozxNXLtSBChYaGq/T8XxTCRakLQ=;
        b=TGxFpOmUyTbaeOIfWSp3lUAIAGWtu7J5lfRGMzldJnRCqU0LiN/UXtfjZHekPboWAZ
         joFqCpyykbaVSD2UEfOBI07g8+mL3Qk+/SuZh7+BimdWbWWppIdgNc29GNqw/gepp5JG
         RcN/EhmfEm4FfgCE3QeGScP1XGXvfLcOChEwqDvQV8T0+RfTP/+JjpfC88y7MQcSr0bW
         SjfrODYXCzSzBp6vvSVW8S6KpvRsVoctlBOuw+qdEMWJq3F2BA9Ee7E833dMX/enz48a
         h/c+p+gWwLP/yH6DbhBl8CP0nHFPX4XYlIaPpuOAh6iW/wGTuPVI6iSfnuPjpYAEKCmJ
         By8g==
X-Forwarded-Encrypted: i=1; AL+hErGXqBsPpMahgnASZKSrSaXLBNjw+JRxZdRj5Mhvg3+vgHrZLAn9kLLLZRlArMasxmykGTREpZv2LZpTw58T@vger.kernel.org
X-Gm-Message-State: AB4q+uH5H/9j14IewoFCBivyWu7rdakZ6Xw+XCMZ6L23HDhDDfdeTlOy
	8uxpCLZdL6pGc9I3cBHFc7BhlfKYpOG7646H7vx20Yf2OYkPW+n44SuV
X-Gm-Gg: AZFdTZezu2cobnjwMxp8RVau2CjsGxGqtHVr8yHLzmY5zORYuSa0MWbuqXbu12RntBa
	yXVfr8BRM/ZHCgRKeDAOgVpU+p4H9nGymN83U+g+N2FZo0iiMNzTmCBYOAnPoJLGzkyQwixyEpX
	fscPEKO72ub/AWUuMNOJtJhyYYYoUu0UB31fIQITMFoaNUjGbjFo96iyWA/wjIGaP3pHrw9Qtkc
	vL/LmIxjYv3kO4pZnjbz10rS/DNbrno66EyEkE5KewZZM4UWJ+hTCoouM4DvVYsEbS6083WvR3Q
	VcGeG3fzHGjeiJPmiU6yQ0fwsvUK1ruNyvRQYJMV3oQeSpUj5kJAVdfqzmqvxg2l7cfkMY6I7L5
	zfvF/GGv6EyNXJ/aFLc4UqO3ha3PuAAzUgYlcayJo9aU7ebTQ/yOaD8rA+hAdf/+rWxTajLBh+r
	bxxnlZ4/+eZxUFGR6LcCGPEYcPjbgMHv3/lRH5MK75fTgCb/uFCVIluX4ScDJKO4Eq6EHL2CEZi
	rnU6cI23wa7/WDt94WnStH9mmOlgR38u6IGBExOjs4L3Tk/EtJbC99f00uFMh9iM2hOPYwa0dZs
	InYdX7TwyLKbtTQCZ24ZWvzi3VZLliQfHquum+9xt4NUzJnXE9rZ95vTmwQG7i0NVau1WPc7NEE
	3nHFWJpyn6nRfzYU5f/EkXeiJLwdVtAi9p84XVf11GMMifbPpKTQODOwVEor3V1RCTg9Ux8Ve3Z
	zRiEiG52NS/jrmER7jV8nO7/K1O4vDvB7FQxVlfXp7GnG1CiyQwj5axAAQuAoFBVjHg9zJ25Nc6
	Ko5q3mb70gHSQ==
X-Received: by 2002:a17:906:5188:10b0:c59:eebb:e70c with SMTP id a640c23a62f3a-c59eebbe8d0mr67125266b.49.1797943628154;
        Tue, 22 Dec 2026 04:47:08 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm242013466b.84.2026.12.22.04.47.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:47:07 -0800 (PST)
Message-ID: <33ec8288-729a-4251-aac1-b55d6ebe2b52@gmail.com>
Date: Tue, 22 Dec 2026 13:47:07 +0100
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
Subject: Re: [PATCH v2] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org,
 Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
 Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com,
 syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com, syzbot@lists.linux.dev
References: <20261221145516.1166281-2-krystianmkaniewski@gmail.com>
 <b7c77bd2-766c-4535-976b-08fa08af6c1c@rowland.harvard.edu>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <b7c77bd2-766c-4535-976b-08fa08af6c1c@rowland.harvard.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/21/26 17:26, Alan Stern wrote:
> Why doesn't the new code also require the sb_writers lock, given that 
> it's doing basically the same thing as the old code?
The extra sb_writers lock comes from looking up the last component of
the path, not from opening the file itself. When filp_open() opens a
file with O_RDWR and the last component is not cached, the slow lookup
calls mnt_want_write(). This is the recursive lock in the report.

kern_path() resolves the path without taking that write lock. Then
file_open_root(&path, "", ...) opens the path returned by kern_path().
The empty name means there is no last component to look up, so the
mnt_want_write() call is skipped.

The same empty-name file_open_root() pattern is already used by the
open_by_handle_at() code in fs/fhandle.c and by namespacefs in
fs/nsfs.c.

The permission checks and the actual file open still happen. Only the
lookup step that caused the recursive sb_writers lock is avoided.

Thanks,
-- 
Krystian Kaniewski
