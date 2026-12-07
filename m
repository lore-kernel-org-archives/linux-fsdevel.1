Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679235;
	b=2ha3H9PHNt9izwFsAcZFmJEh3pqsNrxXT+XxQXm56jjwm3vX4DoMsipd0uWUXQFy0OrH
	 6ZMSjM/MlnF4ypl70c2WS18lSj27EFSmic+g+O7IW50n/E86b66+19Di5Xrzs9CqbYQrw
	 FgttCQDYDR2SiX0ezICvOnPq7fw6+OxmYORbevwjtDU+4/+NtAqeOWh7bhKRtjJgf7YiX
	 atOfsYi29pdZgvgzTvfLI8ycV881177m6YG5w3xeMWSFMskVwK+yGKI61Hc7RWXuOc+8j
	 fwRNZ6k+4lSlgJIw4u258Imm46rDs2QJVfCP2HWeKOIeCjMhMMIv2QKMBSptz+TGTJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=SQAbkXTSEL6e8HoCGMJU7XiRjL76lUCX4hZDxrv7Y3U=;
	b=qgfTYxi0+Yi8xHjvm/QvhLs1sIj1CefMGtZl4zuNT9bH8+kZNqfzZNSy0ydGK2GTyIRp
	 yjRPoRClEIt5cdzV+WBXjk80zzWV/VZ8jx8Fpwo00sYqp9TmZK0mHgjZldTEO7ACqkiR2
	 re2yaTJPyeMcEFBfpBXTpppshlbMAPL7o7Xoqp+oZy3pvOHWkuwOYxSPoGwGZ+HZTj8ia
	 oPa8NvMjAJPx9rWzUdz++U6/b+OZERmgRx5lZ7wiBMqilk+r8sFRuOAQTgm/dZd+6S9qX
	 albG0izMH2rH670DO9udIzwPs3b04hXM0gVVbRXbczvVy97AuljzKZgapWfTkDkt4iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="w3up/lY9";
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CFA606A31C
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 21:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85CFA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=w3up/lY9
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-15ea896ddc8so5061414c88.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 13:33:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679235; x=1797284035; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SQAbkXTSEL6e8HoCGMJU7XiRjL76lUCX4hZDxrv7Y3U=;
        b=w3up/lY9O6Sh5YPCdOD39mKqmulVIpeIL8VdyKoVX/xdG2ZZvMKs9m6A5kq5Mc4pTA
         Eswuti5cAZ5q0VdZ9HBFVkx58PTKvwniHyOar8av3sZYppbdPwBQmPrVON7JxdbTD59Z
         B2qUyalUUN3lVEtKRS6n9/j31fOPpDzSMb0P8SRH7TMKTw4SiucO4Fw7i217+qkqbOh8
         GD/JeRwzPAfLrHBIbZOAObbFrHvgwOCAS/4+Lx0w2vEZThMO2i8FQvOIsiu4O/j48PgF
         EscLNCuK289KZvQFhfMrxQww2TK9NcZbkQ4EuAmhZqIorKFKY8sQ2sRPtA8zLXP172AI
         EoVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679235; x=1797284035;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SQAbkXTSEL6e8HoCGMJU7XiRjL76lUCX4hZDxrv7Y3U=;
        b=aIcd0aJFoEgZo+4uQp4VQSzrXrkhb6PZrfk7kjyGWUNLSMrUeEpY7SkVBanknhRaRf
         ap+sckUieWLiAxu6LmTm9uqbozjaRE3jlOIVmWdHb+/4JQNuKUJbSX3Gnwv8eA5VtdHT
         QSsdJwb4MBE+TDIr8STjdhZ0k/5l2CHS9xBmdhoQydH3y+Q7Pn2K4F/VoJSlCFdtAeS0
         tz8oBT/5LEnfEBez/1X2S2RB08CxnE6COJ03bWSuwazjICJJDIs4le1yFtITKLwba9Cn
         JXskLraYuqfLJo2qjwMZ30W+Fg5o1vkX9lrJNOgQmuQcLH7b1Bn6s5nNQ1Z9AiemUdel
         ea6Q==
X-Forwarded-Encrypted: i=1; AL+hErEpbNsrHfOzYPYJwUM7f+XA+HT3TBC38CCs1iCIAY8iGAfrD1WRh7Qo7FoDEOmpHNnkSR7DykP+dPFbuZ5t@vger.kernel.org
X-Gm-Message-State: AB4q+uH0+ESysWh9lI3zoyIuiADQhAfCjbfGs/answD3ErUA8uG5jvne
	T2iKHT7CRRUEaoOzSYY+5Vqr2S4fq1KczFCz49f2/fkPeOcv+aSSTRe2ETTLijC84ss=
X-Gm-Gg: AZFdTZdXMDqOO31If+wXowPwL1GW06AgiFPIY2WAQVk7Hp7jgXf1TfLVgx1SSpaCQMN
	oa0J52bcFEx9/1yazWX9N8LImM5PUnRKAfVPDgUw1cDFOYX0exQlVOjhZvhN2s4uY2KfWjbNWxM
	pZDsyfQD5mctK8hMpG/oDNR3LMFLJuhH49vW6rFijfMsB7JoLfSlmVA2QzFI1y5tHcjfVWME71Z
	WxNGQPtsVM0zX42G3vAbMIRUEhZTbxqYYq9l/DIxnUm6YvHin2XvVlVtKFG3PX34EG8VLf0GTh4
	DLZH+BYoGdXGds/4oFNHl9YpOHbC+6HMPaRu0SdrAbC8nkLzf8E6MFRbo0tvoX+Z9Azp6T/a4fO
	S/+w61ciKydNKmqRKZyPqhROsi3lJeG4sPs7+W05QCcSJX57t3/Vr155jF6Vh/Qg4kqDbZ71r5B
	yi8A3o1pXrQ+t9Qz/OEEO2OJ/jtwtfxzmAmenxqrnsEDDxPSlc7d1eanmcJ4ix8kr4U+8vP+w3Y
	TvPAcSBKKsQ4xRmPUtB1Soa5dHhi6iHXFbmrJ8MIz+L1trA0NuJZzUXJ99/J2tppCdtwufZJ8SX
	ioNapicX6lhyxQtp2+sQ7lJKIl8lDJlxMDeBR8R+OIHJIPM68zBPY3jhNCBN5eWYuv8IYR/9mAn
	L/bZDkzaGM5vfKl3kd86hm7cCx8LWodvsYiw30lcvf/lcqHbR
X-Received: by 2002:a05:693c:830d:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-3875212957fmr12179819eec.13.1796679234568;
        Mon, 07 Dec 2026 13:33:54 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm47469710eec.23.2026.12.07.13.33.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:33:54 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 0/2] inotify, fanotify: convert to iter based read/write
Date: Mon, 07 Dec 2026 14:33:53 -0700
Message-Id: <20261207-nowait-fsnotify-v1-0-9dfc0957f143@kernel.dk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6DIBBA0auYWUvCECNJr9K4QDrY6QIMQ6uN8
 e6iLt/i/w2EMpPAo9kg04+FU6zAtgH/dnEixa9qMNr0aLRVMS2OiwoSU+HwV4i2dxqdDraDWs2
 ZAq/X8Tnclu/4IV/ODez7AcfXrytzAAAA
X-Change-ID: 20261207-nowait-fsnotify-1176a01a0f74
To: Jan Kara <jack@suse.cz>, Amir Goldstein <amir73il@gmail.com>, 
 Matt Bobrowski <matt@bobrowski.net>, Christian Brauner <brauner@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, linux-fsdevel@vger.kernel.org
X-Mailer: b4 0.15.2

Hi,

inotify and fanotify use ->read and ->write, which can't be told about
IOCB_NOWAIT, so io_uring has to hand IO on a blocking fd to io-wq.
Convert inotify to ->read_iter and fanotify to ->read_iter and
->write_iter, treat IOCB_NOWAIT like O_NONBLOCK when waiting for
events, and set FMODE_NOWAIT on the files.

Reading a fanotify event can still open the file for the event fd,
which may sleep, as it does with O_NONBLOCK today.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
Jens Axboe (2):
      inotify: convert read to read_iter
      fanotify: convert read and write to iter based ops

 fs/notify/fanotify/fanotify_user.c | 141 ++++++++++++++++---------------------
 fs/notify/inotify/inotify_user.c   |  49 +++++++------
 2 files changed, 83 insertions(+), 107 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-fsnotify-1176a01a0f74

Best regards,
--  
Jens Axboe

