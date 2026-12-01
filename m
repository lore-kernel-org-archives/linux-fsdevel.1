Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115601;
	b=zveOqMqAG+RLxv9vmSPOtmZdQ2VuESOG5jLIjFCKf4T9ZrIA/srRU1E0PPNmBgfycsEA
	 V018xTzNniuFWnvXu4RxSDNaAAKtxBS8f/fMHtD7Y7LspEpeKd6Qt6AGP6GfSdgFtgMQi
	 04gaBJwKq74QKn6mDVy67JZzYK0Z4PqvYfi+4IItu3RJPHcjL4LJPefbWpX2+jI7vTo3o
	 FyCFtHpQmN6CmmXcLnrGqJcQX41iLPtjfE/Ogje3SlTNxJBO7wXnfGxwVLuu3YhQgAZIl
	 CUibs1bc8kMev41xfAceyVzQBhiYg+rpYa59zMh3OqV/xJHkVVez8uaBSJz+LjUGA2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115601;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=2M8Mah/duElVEOcWX4Tcs/86kVaA74PB6l/46hCYTeg=;
	b=0RO2vmoEEIWm7dRXBvd6NHR9yO3bIAgs62CvKWtN7C8Toi38XPdzQckqru17uW0yF7ks
	 FYXPpO97lS4QHs1uy2mgTXrAu733O3MogaSyWuY0Dexsvpgcv7pPj6F8Q+XNLxgOzr2cA
	 DCM23iSxUMUlk5P5UFysjpc6ZepLcBHMTQbrfOM5qK3jkGjcMAR9LloiKMzwagXWvX/Yp
	 pWRAfcHWaAUUdE6QBo6DPfS+QPBL3FIAcQ27H2VylZ28dBvI9MUBCOXkkNqKHYEZmgfyQ
	 5V24FwY/P/ZQaWqfqIuLFgnUqgpZNUU7vkf0F1cdeHnj8fpyXqZblyHbmZnWHfv0GQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=black-desk.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA28606A327
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 09:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EA28606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=black-desk.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso10963074e87.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 01:00:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115600; x=1796720400;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2M8Mah/duElVEOcWX4Tcs/86kVaA74PB6l/46hCYTeg=;
        b=UMz8nVgfhrCq/47mcdtcaDqQGhhgKd5wIEz5FtFCoo+kmeuYOQ8sVzOfk0rHXMEVIw
         UY5F/OFUQ49nRMgQ+wxtVdyWgdPamNNZbrcuwSdt6DS+SgKIPuk0i6z10bUr0PmPQnEZ
         4RTL28qsCsR8OtZyUQEbAmrIJ9P4+3DNdbLn1nAkNqYWTZuAoe5JbSK8dMAciT89ByTH
         6Hwf6T6s2oYYu22tI2Lw5dQQ4EDKA+xE+vJBxegAgRnur222Xy2zKIAENE7oKTblASiL
         RSdTFyQYiquOm2w36kL+zFyrI3uoPEDenHUJoAt/c46dPUKbH2dvGQT+yEZ92eXeQRHO
         FN0Q==
X-Forwarded-Encrypted: i=1; AL+hErEe/7l2oZgxMzsfAQBfwguf68mi3NcFXdP8Vatf2C7My+mBM0J8lWOFjBXNn4edgx6fXrvfQoJYAeMFt94U@vger.kernel.org
X-Gm-Message-State: APuU4Z+PABSWkU3Sh1/P+j+pP4DSHOdcmww26JdJQW7+A7mOahuuAA+G
	XDkG0Wx29DHyyph1LMfaUECeTD1ffI3vTYU8Wfw2O7uOkxNbIduhn5FYaD/5mhEb1t8=
X-Gm-Gg: AZFdTZdfIAmABV7gF5+bpzKqXDVvEi76HnY0xhnMJ+cBx+m2+0CvrHwOd8HrChCQPav
	7qOEe1bBMN8IPrXP3c/y2vbX0Up6WWlpYFXZoUJHCDrRcVXW6e96gu/d1n8uODXZgS+3W7Bx5xg
	Lr8UWAmZ4uqEEV9+Gnue648527a8/KhieX1ScevESZGEUXOstn7PCL5Zm3q4RaCRdk7/UiS3SuF
	kDJuglinkEZuDYq1d+VMGU+4L5spMNEOsANVsJhKwkqmNJm5hBbb6GGsX+nblovCjB1TX7P6JNV
	zl/v8+h4e2k+07sAQ6ld7OpKKU0U8ygCtw3Y6AVePX7bCzaZn5thneVEf/J+2u75/fJV9rWhNU+
	cU3SmJ7sld/Xtxk6HuDfFsXMdu/qzuGs5/klK9DWgH6kqd8r7QR67zjctK42gPetRAbyPXBT88M
	z8vvJNA/Lbnsf3/wgalJBY1gS3drJF1Kc6rYTnfSYs1HCjAQvuTFWZkWzeMlQAqnNZHyTU4Ziql
	n4QiGp+h7RFgvtn3DC+Yd5L4u4ry5Faai4buPV2veZ47h3OtbDV+xzVzyrimM0D06ysi3g+ccKI
	69fC33Zao4UreFX1yEhFyssy1Hvhn9WmvDnVoqFICvimfmHE3+3vPfKiwc3SBvJFlrPkR0fvQCg
	o6vHPo8u+6x8tYGi/26iVb68Ka47UntWGVTY/z1Az3A==
X-Received: by 2002:a05:6512:3e1a:b0:5c1:6071:76f3 with SMTP id 2adb3069b0e04-5c1bc87315amr10726897e87.34.1796115599510;
        Tue, 01 Dec 2026 00:59:59 -0800 (PST)
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com. [209.85.208.170])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c358637380sm1179005e87.63.2026.12.01.00.59.57
        for <linux-fsdevel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:59:58 -0800 (PST)
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3ae0d0b9db2so107888051fa.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 00:59:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFpGNoAg8RVR3jjiietHdtzYhjRhzDQaSZ6sDrKx73LjGrCVKRPMwmq8DeFIH1jCN8obco09fw/N0BYrWh5@vger.kernel.org
X-Received: by 2002:a05:6512:39cf:b0:5c0:1796:686 with SMTP id
 2adb3069b0e04-5c1bc716f16mr12214402e87.4.1796115597712; Tue, 01 Dec 2026
 00:59:57 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126045222.20770-1-dennylin0707@gmail.com>
In-Reply-To: <20261126045222.20770-1-dennylin0707@gmail.com>
From: Chen Linxuan <me@black-desk.cn>
Date: Tue, 1 Dec 2026 16:59:45 +0800
X-Gmail-Original-Message-ID: <CAC1kPDNf6CYcwJkQKtP2Rd3xy2MwCz9G-z6ay_GEXAOLK1iO8w@mail.gmail.com>
X-Gm-Features: Aa3M54p8dT4jgCghKKUmMkiBfS8u04tMz7KCSZg5-748QmnKhYd-ttX5MKjJBUQ
Message-ID: <CAC1kPDNf6CYcwJkQKtP2Rd3xy2MwCz9G-z6ay_GEXAOLK1iO8w@mail.gmail.com>
Subject: Re: [PATCH] proc: also check the opener's capability for
 oom_score_adj and oom_adj
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: akpm@linux-foundation.org, brauner@kernel.org, adobriyan@gmail.com, 
	jannh@google.com, oleg@redhat.com, jack@suse.cz, sforshee@kernel.org, 
	me@black-desk.cn, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Nov 26, 2026 at 04:52:22AM +0000, Hungyu Lin wrote:
> __set_oom_adj() checks CAP_SYS_RESOURCE against the task that calls
> write(). A task without the capability can open its own
> /proc/<pid>/oom_score_adj or /proc/<pid>/oom_adj and have a privileged
> process write to that file descriptor, for example a set-user-ID
> program that inherits it as standard output. The write then lowers the
> value below oom_score_adj_min, down to OOM_SCORE_ADJ_MIN, which the
> opener is not allowed to do.
>
> Require the capability from the opener of the file as well as from the
> writer: check file_ns_capable() in addition to capable().

LGTM. A few additional comments below.

On Thu, Nov 26, 2026 at 11:50:54AM +0100, Oleg Nesterov wrote:
> do we really need to keep the old capable(CAP_SYS_RESOURCE) check?
>
> If a privileged opener of /proc/<pid>/oom_score_adj passes fd to
> to unprivileged writer, we probably don't care?

I agree with keeping the writer-side check: a permission check should not be
relaxed without a detailed justification. Checking both the opener and the
writer is an existing pattern in the kernel (uid_map/gid_map), and it is also
what Documentation/security/credentials.rst, "Open File Credentials", asks
for. So I'd suggest keeping it for now; if there is a use case for removing
it, that can be discussed in a separate patch.

> program that inherits it as standard output.

For later readers who wonder how this can happen in practice, sudo's
-S -p is a ready-made example (the prompt is written to stderr, before
authentication).

And there are also a few existing instances of the same pattern:

- /proc/<pid>/timerslack_ns: the reach is even wider than
  oom_score_adj; any process can be the target. The fix is the same: add
  file_ns_capable(file, __task_cred(p)->user_ns, CAP_SYS_NICE).

- /proc/<pid>/make-it-fail (proc_fault_inject_write,
  fs/proc/base.c:1409): the same writer-only capable(CAP_SYS_RESOURCE);
  there should be no security impact, but it could be fixed along the
  way for consistency.

--
Chen Linxuan
