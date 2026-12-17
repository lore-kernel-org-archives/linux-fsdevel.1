Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502114;
	b=kTWgmmvKThDJ/usXHa4YZjfaTFoGpIoskHTfDc3ewwr/nSS58XkP13S0681sQb19w3s7
	 lH3zd33KzYERLNGl2opDuxsDgqyiObgTg4L0EiIAS3BxxAmixC6uKlJYjxjBVkDI05Spl
	 jaZdoSJyeBzHc0yGmmyeFfs5+CBL4GKGhmoWkS5td89EMYiBbcUPQZjoiYjYzS8EhsNe1
	 Oo0L0xTljkv8QBsb59jsb4pa4C8RGf3Z75FQ96fhf4oDkm/UdasYcrRzpDRtSlbOgnyn6
	 xCBkhVD3ru+7gcHB9HeyKyurENkiwZg9/VQ4NKFANeRF9TEL1OHGX51HSSTlMqWCyTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x/vrWqklRL4CTArgF+trlLo1qJzC62ff5azSLutD/BA=;
	b=tgHIa6DMGYtdD8qDN9XaHiM/zCitjNyaQoAYft9/GGy/v00Bwg/1PV8bxDAY8WVv+UkV
	 oBBAH9wWbEm1mC8Z3zDwazmqWT743TFfyUg91oZEIcMaMrgl35tBUi3GkWx/kWzlca4ad
	 lB6vcetQeTMLTTBD6jvUSpyCPtDY3omxPNEkdCFU0u6aUoqWXs5/QJmpIy3IkuS+K5JP4
	 O5cS8Y5+sh77VKOdO7/ws/1vGgXesAiPonV11vkCPvqSxLJmX8OiyMxq5O4HYZS15yBBt
	 WRE8tH9QklO/TxP7YelMzlcXaX6bKVqAglI5buCxd5cN7IeRTt2ahtE5QhRQ2/ddcIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ui48xVC9;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DDA3606A32C
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 10:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DDA3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ui48xVC9
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c559930c761so85265166b.2
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 02:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502112; x=1798106912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x/vrWqklRL4CTArgF+trlLo1qJzC62ff5azSLutD/BA=;
        b=Ui48xVC9qkFnXLHt6CMFvKvD5Ify94WsxWSrK49ZUpt18VIsMU+HTu+GosdHpeBIee
         3TdbUdvA8L+0kIpFdLwJ6URm/mlWgArjIfXJO5Jw6XXHSZe5fIFIANYRAq1i30UdUaw+
         K6KJHiGMlJBtsYaHakrlqpULWafLN0BawhG/wBDX2I2vqEOK21qz/Lhc6SIEEgoRTnLA
         A77JNfYoqyc/ydSIjADvQoXM0plaGMdZBVRES9yYVKyI7GlpYy369zByIC/kF7pybOvb
         zMLOFIcWonx/AUcNsgkIm8O3JSpt5G0GpBE+olaRd6iKmIzKYVy77a4yFyrcNg0JMByi
         nGaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502112; x=1798106912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x/vrWqklRL4CTArgF+trlLo1qJzC62ff5azSLutD/BA=;
        b=19k8hPIPzI9AmQdAq8ccisfs8ZXH/JKe4zi5uvVggWb5xUy8kMRTVebVaM2nSEHBZa
         qweIgKCGUVcOISVEwvO+NkqbnUDMLuUjWLIDj/t0FovkBSyuExNkwAhiKEj6IPJS/9Jz
         s6XI3AUn0X3X4ZB8NwVsZiQ1OyYkJxJtisHUTZQRpI93tVDEmoNBwQDkBSx7CaAUPC/j
         14Avc4xgvx9c4uvi7Xisz4Pe9bEXJeHlHl4hF6Cjc7MnqcG6fpk5+v/0G5RRHCTuG8Lp
         fNUee5JCjF2IKpVQZmniItbwXiwhllReOFAwLVCK0hwKhYo6Kjxvfa0LI1GQdz/JtTXt
         SrqQ==
X-Forwarded-Encrypted: i=1; AL+hErG4biQni636FpTK6uZCUNJg4SipKsr5UaALV0D7Rr+rXz5vSC88n5ahMsQOibAMpTQusC1p3QwUow1aqXy5@vger.kernel.org
X-Gm-Message-State: AB4q+uEpbo+n55aqmy3OuOq/sAGTmt/stCdI55fngdQzNdpjCy07XSgs
	ZvXzcWXS1sFbZUIYCHVIBpGiFSbmrVJ49oGe9p8LubIH4/uMVNfofblh
X-Gm-Gg: AZFdTZfPct+Vy+TnjB9DrNYF9KXGLUbLRPZ9EZyQJppITd7zAA13tIuHozgRVhQbQHX
	jqOyfMPa1geMnhWrUInS2PURWn4vziNSHA8rYKAs/GkmytBAuUp/F2twyPFhcz5HzcB71mh7Uor
	tz8ypK95UoBj9xXxze5QDt9k6YhqVhj4FZK58vzFf+tdGurHKwx2ISc2tcNTtiUK91YIj1rKGoi
	8VXE3Drj9W/9+6wGYRYZVjt1r+nAtQKrvqqXOvepH946ixCUGc0lXDmzSi1XKqYI7GOCbODS2UL
	dZjxFfcqFp9Q10UF36z5W/R5XyR825cBm3BefYIaINfAuA9yYCSU7ThDft4sGaEIbx2LCxqu6d6
	Lqk7Ftsvr3u0SnJlPXBrowX6qpVb4VyTXqk/fsImJx/KmEYUVecXVa14bfKz1knUNbNL/jp40Go
	19R+zKoXfYnISbBWg9Lp56NPnnMKMqMaEB2nxP2rMsFmfSaTYKPqL/gq+goX5J8iDCt6fQGf9xp
	tPrimGn/svl116sfN4fb9cPwVyMivL6NP6/Wbiz8vUF8vEEDGdq2ZnRH6FBovrojgjfsMa4panN
	EkbNPhJDkGfh4bed5eKjIUuWFzhgySQBG1ZjIQPvms8snUThVOiUq6StR5FbgKa1iViQ5CuzLxo
	5YSfUIjP20f17rSvsVaJ+g6PKOJvd9Z0fE3tPlkR9M5UZ3MYkldZBYeF962RmbmrZfkvo1wI8t3
	o0lYjYAGXer6rSlhm6B5nf9ZwW/sxSnE4IJjw7myslxgRrBFlJo3vS76Bg/FDLGbQht6QTuupgo
	Up5x42ALywpSlZS+NjLDX8b
X-Received: by 2002:a17:907:d16:b0:c56:8a24:7b8e with SMTP id a640c23a62f3a-c56a379e580mr90604466b.49.1797502111899;
        Thu, 17 Dec 2026 02:08:31 -0800 (PST)
Received: from Ubuntu.lan (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada2esm159715766b.1.2026.12.17.02.08.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:08:31 -0800 (PST)
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
	Christian Brauner <brauner@kernel.org>,
	syzbot <syzbot@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot@lists.linux.dev
Subject: Re: [PATCH] usb: gadget: f_mass_storage: use kern_path() and file_open_root()
Date: Thu, 17 Dec 2026 11:08:28 +0100
Message-ID: <20261217100828.64336-1-krystianmkaniewski@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org>
References: <f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org>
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

Hi,

I reviewed and tested this version. Adding Neill, who maintains the
gadget code now, and Christian and linux-fsdevel for the VFS side.

The fix looks right to me, and the syzbot reproducer no longer gives
the lockdep report with it. Opening a resolved path with
file_open_root(&path, "", ...) is what open_by_handle_at() and nsfs
already do, and Runyu Xiao's nvmet series [1] uses the same kern_path()
and file_open_root() sequence against the same configfs recursion.
Xue Lei's earlier attempt [2] stalled after Alan Stern asked for VFS
input.

Two things to know before applying it.

It conflicts with 897b6ce67386 ("usb: gadget: f_mass_storage: refuse
files on pseudo filesystems") in vfs.all and linux-next. The merge has
to keep an error value in rc for the file_check_backing() failure, for
example:

	rc = file_check_backing(filp, FMODE_READ, S_IFBLK);
	if (rc) {
		LINFO(curlun, "invalid backing file: %s\n", filename);
		goto out;
	}

Taking the vfs side of the hunk alone leaves rc at 0 from kern_path(),
so a refused file would be reported as success.

Sashiko's review [4] says that a configfs or sysfs attribute given as
the backing file is still opened synchronously, so the configfs
frag_sem or the kernfs active reference is taken a second time. That
is right, but the base kernel does the same, because filp_open() opens
the name before any type check runs. This patch neither adds nor
removes it. With 897b6ce67386 such files are refused only after the
open. vfs.all marks configfs and kernfs with SB_I_PSEUDO, and ecryptfs
and overlayfs already test that flag on a resolved path. The same test
right after kern_path() would refuse these names before the open,
either in the merge or as a follow-up. Its remark about the empty name
is answered above: open_by_handle_at() and nsfs rely on the same
behavior.

A store of a name that is not in the dcache no longer waits for a
frozen backing filesystem. The wait came from the write access that
path_openat() takes for lookup_open() and drops before ->open(). An
open by an empty name never reaches lookup_open(). Neither does an
open of a cached name, which is why a cached name never waited.

On ext4 with quota this exposes an existing ext4 problem in one more
case. A writable open of a file whose user or group dquot is not
active starts a journal handle in ext4_acquire_dquot() even on a
frozen filesystem and hits the WARN_ON in ext4_journal_check_start().
In a QEMU test with such a file on a frozen ext4, the base kernel
blocked the store of an uncached name until the thaw. With the patch
the store returns at once and ext4 warns, once for each quota type.
With panic_on_warn=1 the first warning panics. A writable open(2) of
a cached name gives the same warnings on the base kernel.

Ye Bin's ext4 series [3] makes quota acquisition wait for the thaw. A
deadlock reported against v3 is still open, and there is no newer
version yet.

[1] https://lore.kernel.org/all/20260927082011.638723-1-runyu.xiao@seu.edu.cn/
[2] https://lore.kernel.org/all/20260729103245.3744500-1-Xue.Lei@windriver.com/
[3] https://lore.kernel.org/all/20261126123611.2517017-1-yebin@huaweicloud.com/
[4] https://lore.kernel.org/all/sashiko-outbox-274879@kernel.org/

Thanks,
Krystian
