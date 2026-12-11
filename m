Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018149;
	b=aTqeiuwdIUkqpuw7RRLt/eX/VS5yuSFRtSTjK2DkMny2tuR7htE0R2wu5g88xagXTNr4
	 XICp5MuiM8CY7Njtv26YYwVsdUrL8QasOtammmTVwKs5xOCBM1+zRlrKEvuXipvGn4IBB
	 sUy4b4zu1dGkydUJCZ6aJTYhzTibSo+UxmYDWu6r1Xw9jc/R/5jEkYk9KknlnvWUdPsrI
	 mhiLOo5Lb0aRfBddaVc/4o+wYb/dPo9Vt3PRd8W/pxKJuUrgM+xmupeuresBk/OR7t9eC
	 nMAehH5g3kzm5+6gQ2Ngv2zuxiuqnBjoOwElPnt7QyIsYFomOTnZBeZ/tewrF0j0MZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cA4SJFhrxV/RrPuyXLjudqRdXEZxTb3Et1xMGpiForo=;
	b=yhnenAwiQNK3amCpXQCPKUxObD9cJM464glMQFPGcCjqC2uexbCY8bdn8eNKb2m9XrpI
	 oYCWjahwQTzeVJ3PyWJsataHqNcY+Hr23q09dBLiTLfWH6QVNZHxi2QedGOVPcRGKgERG
	 m7PHz2xm8xEsLIcgk/R5uhCVSamCbkOoY+lq3/2ycGRtV/QzRfJ3/E+NeWw3FXr9nWwQb
	 O2IweqCngbyEwg9JyOIafUfCFPzu5hu1JNelTtleZYk8KCmh5ZRnORyJJ+ZWFj5gcSvcZ
	 oJQF3Cx6bOtOwzSXhf+deIwHWI0vWk6Pwj+p6ChEghGfPNolMoxOZBXjWtC2BV9WTYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAgAtOhr;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1845606A691
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 19:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1845606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAgAtOhr
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc2ca6bc6eso6267525e9.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 11:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797018147; x=1797622947; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cA4SJFhrxV/RrPuyXLjudqRdXEZxTb3Et1xMGpiForo=;
        b=qAgAtOhrY8XkvtGIKUADJm2VXKwQbcdhiR4DZofVTC9uwRk5xNnLeuyReLnxGxJyBw
         jlRNc4dHqtKjfQTvAWisEIOXhAvABidIU9RAA7dFTz4lS2LJkQqquBLX1ed3Q0ksWUGf
         I90CKsKKBV4CTrts3CIQrCIi7/zpERrMf5zzcO+bVVUCLVjrIGw1SOH8oXWNZeDf5M0j
         Vd2Od3+0awKBRhrzmPp/DQdgSc5qXUh5JZ/f1v63rFB1u3YXLsA+A9YW+Lwy7P+YiKmP
         H7T3cMG2MKAjVmdWor8XGwPZOqISGHMv6tCzx4aqOV9eJaJvUuRQKIBrZygnA86uMRZM
         H72A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018147; x=1797622947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cA4SJFhrxV/RrPuyXLjudqRdXEZxTb3Et1xMGpiForo=;
        b=BNZHltnf7RSsQIS3xI5t9+LtJhO+YJjjH3PEcWF2p81hONYXSGfTp3PO6VLcaLBA8T
         bk21uny4OxI45lpfF6TXTH/WfF0bQNGYRlS8AUNkhClDqlqx/MkPHDGGnGvzKmcyz30o
         yMXsach7mJSA3rtUCB8IQlfkZ5WFOMnQ+qTRUM7hEn7Ud6z2ncs4ay4S/cQ1P2UZESl7
         POyed9J3UCssTVQWAgthzz8/GMFUJhJcuiropy2034b1w/9OnknBckLkAhovXHBRNa5j
         xYvmVdwszCPhadESNoMic09WuLrMbQAGc0AWsvcTkq+UMj2dygPyedMKdv3SbZdKYL6y
         LpQg==
X-Forwarded-Encrypted: i=1; AL+hErEQrB0AT5SQ7bw2OXR+uRiJRAWUGB/9N9zmh/EYZAUvp9hyqOShFt0hGDuxjUHTYz5d6ugVP73gCb8+2cGq@vger.kernel.org
X-Gm-Message-State: APuU4Z8QpBVV3Efb9JQxiMwamgJSpa3sgteJ4Jq0L6hFR98lxtZEDtdQ
	ItxCttuxstI+PIbiHwJa6x7Mufpl9WzMaz4ETI0c90HpXY/Zsjno7ax8EzHEaHVctSnNXCOR
X-Gm-Gg: AZFdTZdhaIFHOadWuIIfBfYHq2XSValArX6nAtfdHfQDw2DnJdWLNi1HhGfFzD5i91N
	IyooKrKdwBE/AFsJMZjOZlOekm3pRkxh76J2OfgRY13HcIPShbUXkCeLTp4TNHUzWZMY+ci3Eqv
	Ex/rG8FPoJ33ckRUTblAZRFVXD3+dn2tyWSmNifbh2AQyIY5MzYkjX0xeIhxS8UtTCWH3hJaBAC
	NmyYLwCuJQHX67PMlg/henkTXbMQs9qwYagM5nLLHUuqUpcB98kTYqwnqmxn+MF3rBEdMdh/qBN
	nDU+UwQXtFQqahtECywhNHGY157GtP8ojL+GSBNvmD4aHoWv3ssR1TZz1UVMl8p9Rb8wu+2I5aN
	5vhte5OqbYVHnDiKrmGNHiX6YnnANhCcjkfxxM8Iyf2BnpSxIukN5FT+MkiHYw20YrfBV8i8ROu
	26BXuzxFPwJZyuqWhGENu3lZg6ZikhNjxwSKzh6xzpyyiuCgs07jEnr6MJni0DRzdU9W6ifoLkr
	TCyQxla8tXy1oya/zzkP3n0UL1ohCxbAEfIiqeB1SeTOglnWy+AQ37K//yANveCI/4PrjwFLaqU
	SJlCzVEi4gpQP6sya1pugxkYEocIlqfhnjTXcETh1yTEp+yq5PJTeNiFs5lfo0wm/K0WnuyjHhb
	z+6wYBcBemTESNXdkdmcwYiCnq+WJBXgcTvaY2h5BA2NJiJNKXs+wYUh6aNzsZVbxXd3kUbBQ/C
	qFnd+4jzzOQFeyPuADhijK11J53Qsx5UhbvzBmBif+EuSop+aHSBd2J2ZJ/HATjQxdMA==
X-Received: by 2002:a05:600c:a5a6:b0:4bb:643e:3b8a with SMTP id 5b1f17b1804b1-4bc31993405mr6880395e9.17.1797018147256;
        Fri, 11 Dec 2026 11:42:27 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (adijon-651-1-102-98.w86-204.abo.wanadoo.fr. [86.204.145.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b366csm7909878f8f.16.2026.12.11.11.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:42:26 -0800 (PST)
From: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
Date: Fri, 11 Dec 2026 20:40:09 +0100
Subject: [RFC PATCH 3/3] Documentation: virtiofs: describe the connection
 inode watermark
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-inode-budget-send-v1-3-9558180a3c8e@gmail.com>
References: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
In-Reply-To: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
 German Maglione <gmaglione@redhat.com>, Vivek Goyal <vgoyal@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-doc@vger.kernel.org, 
 Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>, 
 virtio-fs@lists.linux.dev
X-Mailer: b4 0.16.0

Document the two device attributes, the budget range, and how the
first mount selects a value. Explain how subsequent mounts share the
connection and how the live setting interacts with objects in use.

Signed-off-by: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
---
 Documentation/ABI/testing/sysfs-fs-virtiofs | 22 ++++++++++++++++++++++
 Documentation/filesystems/virtiofs.rst      | 27 +++++++++++++++++++++++++++
 2 files changed, 49 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-fs-virtiofs b/Documentation/ABI/testing/sysfs-fs-virtiofs
index 4839dbce997e..fbe51a2ed3bf 100644
--- a/Documentation/ABI/testing/sysfs-fs-virtiofs
+++ b/Documentation/ABI/testing/sysfs-fs-virtiofs
@@ -9,3 +9,25 @@ Date:		Feb 2024
 Contact:	virtio-fs@lists.linux.dev
 Description:
 		Symlink to the virtio device that exports this filesystem.
+
+What:		/sys/fs/virtiofs/<n>/inodes
+Date:		Dec 2026
+Contact:	virtio-fs@lists.linux.dev
+Description:
+		[RO] Number of live guest inode objects on the mounted
+		connection. Reads as 0 when the device is unmounted.
+
+What:		/sys/fs/virtiofs/<n>/inode_budget
+Date:		Dec 2026
+Contact:	virtio-fs@lists.linux.dev
+Description:
+		[RW] Soft reclaim watermark for the mounted connection, in
+		guest inode objects. The range is 0 through 4294967295. Zero
+		disables budget-triggered reclaim and is the default.
+
+		The first mount takes its inode_budget= option or the value of
+		the inode_budget module parameter. A write updates the shared
+		connection and queues reclaim if its inode count exceeds the
+		new nonzero value. Inodes in use can keep the count above the
+		watermark. Reads return 0 and writes fail with ENODEV when
+		the device is unmounted. See Documentation/filesystems/virtiofs.rst.
diff --git a/Documentation/filesystems/virtiofs.rst b/Documentation/filesystems/virtiofs.rst
index fd4d2484e949..e0bb752d327b 100644
--- a/Documentation/filesystems/virtiofs.rst
+++ b/Documentation/filesystems/virtiofs.rst
@@ -53,6 +53,33 @@ are ignored. The atime behavior for virtiofs is the same as the
 underlying filesystem of the directory that has been exported
 on the host.
 
+Inode budget
+~~~~~~~~~~~~
+
+A virtiofs server can retain host resources while the guest caches inodes.
+The guest can start reclaim even when guest memory is plentiful by choosing
+an inode watermark for the connection.
+
+The first mount can set the watermark with the ``inode_budget=<n>`` option.
+Otherwise it takes the current value of the ``inode_budget`` module parameter.
+Both accept unsigned 32-bit values. The default of zero disables this
+reclaim policy. For example::
+
+  mount -t virtiofs -o inode_budget=20000 myfs /mnt
+
+Allocation above a nonzero watermark schedules asynchronous reclaim of
+unused cache objects. A pass aims for one eighth below the watermark and
+backs off when the count stays high. Inodes in use remain live. A later
+lookup of a reclaimed inode can require another request to the server.
+
+Mounts that share a connection share this policy. A subsequent mount can
+omit the option or specify the connection's current value. An explicit
+conflicting value is rejected on a repeated mount or remount. To change
+the mounted connection, write
+the new value to ``/sys/fs/virtiofs/<n>/inode_budget``. The adjacent
+``inodes`` file reports the guest inode count with the policy enabled or
+disabled. The device's own resource use can be measured on the host.
+
 Internals
 =========
 Since the virtio-fs device uses the FUSE protocol for file system requests, the

-- 
2.48.1

