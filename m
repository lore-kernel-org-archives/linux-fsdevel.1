Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385169;
	b=EEQlQIss1lSjgYcW33Z3xw6LUr9GGVWdvrXeqfKF9G4MSSniz1JNnsrsIzW6c7IHvU5x
	 rtGATyySFyFoY3XM6MJC7Dg7+wpj7TN0OmZeFbCL3y9xbC3S1A1HfBrHVQDoVXBGPe1xg
	 q917rW1ocH/WnXdKayELj4Js2loUPv3VzEQALWwNRvsBVb08PSOnowLc7lyNLqlIo7S0P
	 danb+AYBwNkwVb383EGOIT540r2h8cGj9dhlXtdi034oCoeA3/1tr1QyCHLyvu4fbHnnO
	 9YZQTU1SYB+mTZsURB2ZrJzU7IoMP6+yHyCu8LYKUuyv3nUVjLQh3XM6dSkRPV+W9/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385169;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
	b=T1nXw+G6nkHrxlkzFHpzP3JqG9MJoCtfNTBtArXdhkc39PxedtDM0haUu4Vs1lzIAizS
	 mAua2ynBXwnxuDRss1hlaGX4xrharmCuRC/tF8NKXZZkxS7/ITF+TXQ4TyCF/xtcVHdnU
	 890uAdriGExhmF2k/aSRDWcY200bvEScvbj6mBsOBKCihsLrxf2BmpMowNl7nju223Pw6
	 8y8cjqXvdUBW03cXZLueIEW9SE31937seHRfqRCDf+MTlAgZLeOJPSKwmP+K/hGW7eCI3
	 CCwPHA37r9VeMjhBJ40LPblbnJgQtDOFjb3sR58cXic64w2I9+uGadnefrecMLHMkGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4A3606A31F
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 01:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D4A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-86445368e48so1577061a34.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 17:39:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385168; x=1797989968;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
        b=qB7SGVF9We58/S7FxYkwJZuoq6K/LrFdNw/SKB9VGPKOE4nKTRGhQqytUHY1R2l8Cs
         JrloJ7MBfLlIEJ1zyNi1z3uER+vLgW3sOZso6R2IWuTZGqcPCqu8AMEAjb6eLo/Knnq/
         /aQS3RLRsHTAWmSHG/ORoQRBlet8PdPtrbVHA29o3QWFx/3arys3Rj+0/FbdTeLZvzzf
         YYeJ7W7euh/Kin3LzafLNOHDGptRME3DqdFAsR1R/xi8493svlL8aaxwnewYYqMrU+Rh
         DJcuaGvCeUFaPz4zw8vuSN7OboVAxumGYcFpeFf9qdsqX72o1n9c+TeSLCgbW8JUC0Ox
         O/1Q==
X-Forwarded-Encrypted: i=1; AL+hErH2YvDmWCGK3LkGHNLYmYPw9YPwUZWxUaiDMb8Pt8MD9ckF3bhTqD/Vjwa14qMmXCtij2lCMqQlUmmzUwHQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEVKWh4vzKPz/8TYcuGUaT5Q4KVkQ6wQD2/zw/R8lgmjK4+q/7/
	T9cTJ1l2z1K1Sqmcrc6zK82FNZS+0Ybmd8+3WmMUg2DzDmNVxkcmk8InQ6Ktq4V7Pk6n3XUAm6i
	WodwIMN8tUwHchzKx+M4Hc4mMMJpCn3ntmYUSlQV4m/4fNW0XRB2HhPjRZdQ=
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:188f:b0:71a:f064:8b06 with SMTP id
 006d021491bc7-72005befa6bmr363610eaf.69.1797385168446; Tue, 15 Dec 2026
 17:39:28 -0800 (PST)
Date: Tue, 15 Dec 2026 17:39:28 -0800
In-Reply-To: <6ad817d8.a20cb897.960b0.00ca.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b21ebd0.26e51036.23ad4e.0228.GAE@google.com>
Subject: Re: [moderation] KCSAN: data-race in pipe_lock / pipe_release (18)
From: syzbot <syzbot+c4a4cf7debda88305d2b@syzkaller.appspotmail.com>
To: brauner@kernel.org, jack@suse.cz, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, syzkaller-upstream-moderation@googlegroups.com, 
	viro@zeniv.linux.org.uk, zhujun2@cmss.chinamobile.com
Content-Type: text/plain; charset="UTF-8"

Auto-closing this bug as obsolete.
Crashes did not happen for a while, no reproducer and no activity.
