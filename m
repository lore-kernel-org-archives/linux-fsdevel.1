Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795893736;
	b=Sqrw2hzT+/pwGFe9n1Gmlj9zOQhGWHa2+QgX6Hy5DFfxSSJfy5MnVlnjRWaVAVLzkJSH
	 08weHQKUBs3H/UaE1oVWv8E+E4ibXBn4APUZUBRrOkWGl1IwmxdPMsW4C6uwJuns3eCJN
	 XjlWNwpbpKqWnFfvZ66l5kDK+Fss0TAU+bbkqIgKIrdGDFbyrsJ9wlD54sVZ1C/VJ21S8
	 J5bfjeSzKJwVLCY236crkoFLlmuSnB9yuVZCmOBAoMUoVv8qIUgtzxKia4vEe/cLlhBFN
	 BY2DUth0F0LXuYTKjqxe/2Ih5T+QGlF80Uf4+0NWriyT1py1LX6odj88EtEQQhVZmbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JETgnnuy/TYspCBqj3YJA1BqZ7//3+jC5nTRA+HallU=;
	b=va7znF9bpGWVyk5N/w+pKmyf+N6Zai8MPXthZwIc/IWPIxgp9yGRIuUWlVZLEV3hsqC/
	 SWKXsX346q8lXKk+yyAt/y10+TJ91zmygz81yoGfTS2SaKCxUgoTANu3KrqQ4PktBUqaH
	 srmzWd7YdspFYeT2i9uVcNElZUjosU2FaGvIrDRBGafS0tHVKZHGzDwWgXg8V2kWVglBe
	 5YQ+FYMqKE0/gdiomDI+6tGpPfTaZC2b3mtDbL7+yf2sE1c4ddVfDHvOzNn1nDYJLFVHG
	 bVta3/it76MddfYkktx2ckAVBWtkxvKzIh15gb6jPVAE90EmarjdZuvN/AQGOI0ZAFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uog8XOqc;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 506B1606A321
	for <linux-fsdevel@vger.kernel.org>; Sat, 28 Nov 2026 19:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 506B1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uog8XOqc
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso65204795e9.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 28 Nov 2026 11:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795893735; x=1796498535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JETgnnuy/TYspCBqj3YJA1BqZ7//3+jC5nTRA+HallU=;
        b=Uog8XOqcz158wukYhNWwjr2zbGyiL/VjBleWF+EndfTzntvCUctd0cbOTjmj6hYgs4
         7vymrlzuJp1whUHoHOUFX9J8qLboUD++D5AwAlF7l5G66a4mgklqNm3FCip90lLs09s/
         w+I/KzzOtgazC5ZMrukhvRyX2x6hFkIqC+Qe/I9EqVt5W/GVPFerYbslEPgmqkxB8ZiI
         KeSkbFPXUQddbmNUv772lR7OaF/Hc9XeoNiFndq6Pe6bToNfwfQ4hFVgZogHRyCCAvht
         cUUuNbW0/+6B37oW7G2YEFzsOm49gvixfDygxaV7m8L+Tm59hU5Vcrpi8XeNA55stt4y
         TbmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795893735; x=1796498535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JETgnnuy/TYspCBqj3YJA1BqZ7//3+jC5nTRA+HallU=;
        b=M3ypS2LjvWOqyUBDeI1pv3Ifgrkj0F1DLKy0tHf0puGmgxSDC2E1SZuLlw09ygaMvF
         o8dQz8d5dBczqo1hKCgCwO4GBwqQcIomulw0MIMoHoONdA7jCqMO9UuwJ1j7d0pHuyeE
         8bwZL0RuF+ghEE+vItXPPdKFQLFq83b4XcamM2fXGrOGjTtojI7fm8LCVPdqdd+7ly8T
         HKxKMYuCLhX0UCVE0R2KQh+BB75kqV3NRXI2gMebIqfH7+DXmXfyLT/Iiznb08oB/KTX
         iJ0r6wSJDyhCeZv6R2Be69hqAEuHwQilR03DoxaOt8jG+TqKLEXrXHBwB+6nWl5cmF8z
         WPQA==
X-Forwarded-Encrypted: i=1; AL+hErFkvEnDvioib+63vPqdiWCW8n1ARDh8t+YWsBcDnLUJscvwtEvCR4dlIF+Q8Xvx9GZ5MWZEhn+DgJ61kqRO@vger.kernel.org
X-Gm-Message-State: APuU4Z8eedzk4jXcWoqaL9h9z9T3NuQ3tl7fFtlbZpdjHUwsoclt9ZOo
	83PuPR/Bz/PdhwpfPi6g82u1Bn4vySdeXdlrh7mpHx6Wc8zgTafMiRnb
X-Gm-Gg: AZFdTZdr75zy9+QwsSkgGlvjkY64wdcvoj2kWA4Czgj8ZChW6LOLwocNG4HP8PDgPO7
	feRI/wTOu57GH+huTcfzKRgZzeKZFmNtzNQ6Xh9A0K7OcpgzgA1L28YK7rcaTOXjpsX4CqJLp9L
	SVPtfj3bUuViq8QwdmKHtrgYcHjy/Smg+BdTYF5yKxU/jwirBMdFA3lHEr9nipkFyjLA/C9kYnG
	C/6nZOrDZt0T5K46mSC3Wc9xEi2BbW+qniW1vG7nXLIPann1gJLDA2zytX9gizV+XbgMFwm0SWy
	35w+dy1Kafv7A7iWmDRJ7gIpNmMW3rA4//jHOw+CS/NanLL92VtIheUxS4ip8OB3m9ZoMsqCP0Z
	S45mlP5lnTbsxMb81oWOmnxcUXLqO0bslvp2ApZAT2aQXrSq6YCe0BCNFFn5a++g9txrnmyu/OW
	yDwSIMsXIOX4FQnemZBNsp7xwgH9VChb3sNoZtKiUO5tsxohTWIJL6EhdkmM2Lz6DO5eC/Al5JV
	1zKfGrQ8mEwbWEiJsC1xa15K3AcwSd6d09ovs/xFp285stAAvnoJoX67ffv5vy2YLqaVaEopCkO
	8K6/mxmtBfwjVv+8NU9lPiUg9uH3Jj42SUpKlliQvDUJdzBGXtMrKI8df95OUd6r64mlq+xEwHL
	dlztcZLOt39OCVjhmH4Rl2AyOjyC7CD3d16h5YlCaZhzFbeZJrWaFDhxI8Sme7ia1fDfSFD251K
	c4dT1TSmnY3qnKNCNyoV4O2cMC8q8fT/3S6YzQvQ==
X-Received: by 2002:a05:600c:4f84:b0:4bb:5f3b:25a9 with SMTP id 5b1f17b1804b1-4bb88820f39mr536768845e9.30.1795893734417;
        Sat, 28 Nov 2026 11:22:14 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-a9a0-e301-d19e-76f1-f69d-bf77.310.pool.telefonica.de. [2a02:3100:a9a0:e301:d19e:76f1:f69d:bf77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b2c5sm779630445e9.5.2026.11.28.11.22.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 11:22:13 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	peterz@infradead.org,
	linux-kernel@vger.kernel.org,
	mingo@redhat.com,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	paulmck@kernel.org,
	boqun@kernel.org,
	shuah@kernel.org,
	kees@kernel.org,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	oleg@redhat.com,
	bestswngs@gmail.com,
	xmei5@asu.edu,
	xujiakai24@mails.ucas.ac.cn,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Dominik Maier <dmnk@google.com>
Subject: Re: [PATCH 00/17] sched/mmcid: fixes for execve, mode switches and affinity
Date: Sat, 28 Nov 2026 20:22:02 +0100
Message-Id: <20261128192202.93895-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <87bj79s11m.ffs@fw13>
References: <cover.1794932121.git.mathieu.desnoyers@efficios.com> <87bj79s11m.ffs@fw13>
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

On Sat, 28 Nov 2026 11:28:05 +0100, Thomas Gleixner wrote:
> +	/*
> +	 * Reactivating MM CID is only required for the success case. The
> +	 * exec()'ing task deactivates MM CID after bprm->point_of_no_return has
> +	 * been set true, so any failure after that point will prevent the task
> +	 * from going back to user space.
> +	 */
>  	sched_mm_cid_after_execve(current);

That doesn't hold under ptrace.

bprm_execve() uses force_fatal_sig(SIGSEGV), so a tracer can suppress the
SIGSEGV with PTRACE_CONT(pid, 0) and let the task return to user space with
mm_cid.active == 0 and mm_cid == MM_CID_UNSET.

I reproduced this on tip/sched/core (arm64 KVM, RT and !RT). A traced
child unregisters its rseq area and calls execve() on a static ELF with
an invalid e_entry, which fails in load_elf_binary() after
begin_new_exec() has already run. 

The tracer catches SIGSEGV, sets PC to the mapped _start, and continues with
signal 0. The child then registers a new rseq area and reads mm_cid:

  baseline (RT and !RT):    rseq_rc=0, mm_cid=0x00000000
  your patch (RT and !RT):  rseq_rc=0, mm_cid=0x80000000

I also ran Mathieu's tests on the same kernels (2 and 4 vCPUs, RT and !RT,
PROVE_LOCKING=y):

- execve_test case 1 (07/17): fails on baseline (0x80000000), passes on
  all four configs with your patch.
- execve_test case 2 (08/17): fails on 2 vCPUs (mm_cid 1 on CPU 1).
- execve_test case 3 (17/17): fails on !RT baseline, skips on all four
  configs with your patch.
- exec_affinity_test case 2 (12/17): still fails on 4 vCPUs.

Thanks,
Karl
