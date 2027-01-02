Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798856136;
	b=LtdFFj8kBsGkVFBbPcAPACOD+Wl8Tj4PrFSPdkVuPYfSk44N4necCAHMKBJqnHYnu2b9
	 jyYiF6nCRoGTj4QOUA0il9m7VYQtT/fbHHmKDg8ebJpnID99h77qHxyXF1XZmTJCxgwCQ
	 Hk5ZyAM9WyZ7WPfLsBL/sJdza6L134J2xZJGDGDvoQXMwglFw+Oo/6aJcZ1/erByiHcKC
	 zGk4WgwiqoBAtg1r8e2h/WKRNA4BQFHk5yYOu66/zp1nwKZ+6CiF3o5TlM7friKNXMtVY
	 v94uxi/aOEfPS7r5ixT6bupbjvEGS5nV2EiRsQ6BnxWLZvDjH/m3BqACxggQB5q+tUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798856136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=aWR94msExeGlJdq1GMXUls1pBTEyojdll8mywWt1sT0=;
	b=RbtGkNWyv107ZA5ZIQDPIDqBIp2cOet779p2lUnuyIWcTcCPDKO5ExF1c2527CaD17tj
	 mTfss7yk3bhQnXjAG4vyarSCHhFy+Cg1oO2dmjcZWnvOWCH/4I2iei5ihsw6f4HL4WWMF
	 bSEECOkzHfum9+rv9z/SfJoWYX31BSMYBqXc2iGuEXiJSK9XTNTRZLe1GGmq1fd8LNfYF
	 eJW+OwEpiMf4tWiiYY9Hr8fO2BMBEy3LjkmAQTjdsY0MV3YmK0RVxN5d3hcdnVbidZCPk
	 v2A7unGsKPXBu+rZF5/wVipszQX4ofZgWqa3c7IkMYOPxQj5NzgQUYHmI8wh+aluR6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Ev8J4swG;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F172606A31F
	for <linux-fsdevel@vger.kernel.org>; Sat,  2 Jan 2027 02:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F172606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Ev8J4swG
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ffcf1681so12142596c88.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 01 Jan 2027 18:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1798856134; x=1799460934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aWR94msExeGlJdq1GMXUls1pBTEyojdll8mywWt1sT0=;
        b=Ev8J4swG0l9r0X6zT+gEe1iwWo6xbvgDmZIdNUhooavgETSVRT4pqbNE8OdRAYamUn
         78Tb/KJKM82B+SqzI8DGgR2oSQ1pMA4NbdrFa8PYsukgs02JuWdqplsNyF7zARXnFsfy
         iJKtsXhHJJDrJa+CFy6O+fedZwpPe4GN4fxGw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798856134; x=1799460934;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aWR94msExeGlJdq1GMXUls1pBTEyojdll8mywWt1sT0=;
        b=cgMaduyJK03mWt1icW958049ER7M7Ap8yL2nV7Ya4SW83yh/u3veHGeONNsoI3b9pF
         xqyrx/AzSJB5rWcCsqTTr4uWNqX2OLFRp18DXO/nPV2TwslEF6ZFxpFsFscczwWEghjS
         hTQ6/CoQpeKi5vIr6zfcw5Sc597TZ1B9VFIyie61UOyTAxDMGc5RsDsxDHZBghEsaehb
         E6tn3dBewivN0PPiOkMGXHIXctu+D5IGKz3pd+5Uz7VUqaq0epyboXP9N9aMNuSlamPt
         Nr7j7znVBcJ+XaOguMLruAahHUNIVue/8vc+csbAtYsWlYIrqG1+7/fpRFVsrRFfan8i
         to0A==
X-Gm-Message-State: AB4q+uGbEx254N4dWA4T3Y1jVhkYyJ6awHR1Bco9RuMtI+JcG7UA0oHD
	hLeMrCt/0LeYbCf1BRqixKfRPOysevYhX8nBxV8PeXzIURgX4hJdKRKqyqno0VxibXw/S5MY5iH
	woirl
X-Gm-Gg: AZFdTZcjZh6beiOjvjpIgPP6FHB92pqKFvlA8XsBWBdcrROLOD+2FZYFxRQOTLxUR/t
	B7uf/MsyWtn0WLptecaCqX4OInmixm530l+xiNnl6x8mUJZnoDVUiP2T+HXbdd0ibiNzIVNzxdZ
	rtuB/ry/JxSHhJ+pK4J7wJ5C6/UBwtrYkdmjk3ApEORXXqzpnp1G+ldv3XYGpQzGmxj+gkTJgpO
	6wRrXjpFOmiOAGgFH6/rpGXxwEkDYDXin+iLKTrihgJvexe8w+djcmAv4YrVmmnYSeCD44kpllb
	BAzLSVMkczk20RFi4gQ5DXWW3kMWiT+Cg0LnslX1zhXzzoaLDXRUsDuWjfz6iS9ONFy1ym/ICKm
	pMFW1oqWLEIMvIEZzpjOllOcWBc+P4S/oNe8XCM/0Gs9oPLEl7DfgJ2t06WbMqNU5nL2azuqQcI
	6GZwLPI8uF5X4se5d+VuUPd2FvEBbQPS7VNeEJgUXG8vSbg0m2/nOS2KU2zEJVBEDWQ+9c5RVN0
	fNLKrTOY1KlJTEPWyA2+kP43kR191lP79YLDl+1EcwghozI2T3HzzLBHcpp7mUl1gZesflNV/kL
	YPpFCg/PEqaS8/AJDANd1zp02mDT66vI4LLvnOe4awDPgAICuoMPkcdohLIq
X-Received: by 2002:a05:7022:e887:b0:1b0:430d:d81c with SMTP id a92af1059eb24-1c9b98bdc98mr42490320c88.25.1798856134224;
        Fri, 01 Jan 2027 18:15:34 -0800 (PST)
Received: from shiro ([2400:4162:2428:2ffe:3d51:7e1:6575:5f6])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1c1601896besm116514787c88.12.2027.01.01.18.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 18:15:33 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: dsterba@suse.com
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>
Subject: [PATCH] affs: Allow splice to write to a file
Date: Sat,  2 Jan 2027 11:15:29 +0900
Message-ID: <20270102021529.1437843-1-daniel@0x0f.com>
X-Mailer: git-send-email 2.55.0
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

Currently using spice() or sendfile() on an affs filesystem fails.
Use iter_file_splice_write() to allow that to work.

Tested against real affs filesystems from AmigaOS 3.1.4 on an actual
Amiga. My homebrew "cp" command that I use to copy kernels into my
affs boot partition uses sendfile().

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
---
 fs/affs/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/affs/file.c b/fs/affs/file.c
index 23e088a7ed4f..662d3a0b8482 100644
--- a/fs/affs/file.c
+++ b/fs/affs/file.c
@@ -1009,6 +1009,7 @@ const struct file_operations affs_file_operations = {
 	.release	= affs_file_release,
 	.fsync		= affs_file_fsync,
 	.splice_read	= filemap_splice_read,
+	.splice_write	= iter_file_splice_write,
 	.setlease	= generic_setlease,
 };
 
-- 
2.55.0

