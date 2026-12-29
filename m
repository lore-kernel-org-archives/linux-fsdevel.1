Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553610;
	b=gwdV4hIW8C3QwGsAMPGtcvey2Zb7Srj4Gbd38DO5gexVcuciPHElMNXlqh7P238YA3jF
	 /CaW1WdIw4utnYG0erunYhctDyBB4iVYiWRrrQ8w1m5P2XhvR2Xn15+UquKKgCH+ZL/1v
	 dUt2RA1KLkBGcaQucsVIQFtAe2jqBIHVf2qkDZkaJ2a66Kg4jcENr3GccqkXo8Im2jOMc
	 g3QSszKRZmJCjQZ6zFloeyjQjC03VMO//G5JyueafAS4Mbak9NtZtgV9hAI3UDxJB6kgq
	 9kftColCn9Hk3vXUsOcFF37bPjwn8sXgJIubg5gJp9XqGzKq2yMscdPf96Poy4bE01w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7LmCQPyH5CBOeBIZ2TVPoZYwe1jNDxXLOEO1hOMZIBE=;
	b=5K/iJ7ir3+fXv7kaE6R9WS6/kumqvRqNSm2S9X99I7w4MD6Y4DFVCw7VsEd9qh4q8CBi
	 annCgA1YXuYcxDXqEeNxM2AqN7T2/RzuGMi/+yLYZ+9T+ETO8pyA//u/uH0OQu4q/NZXJ
	 i0LoC8kEA8qeJaRsjbbTuk1HbhUP0r303jJKD1n6cdeu9gYr7KbCGFG/SEI8pdQMuBOGS
	 qS09yATD1J0VUB9dNrJK/d/cZMBbaepn9K8rl5raSm8T6RAHd9YH+aB0CDmX72MvPaCpa
	 YYI5Sj1KI7LcpXE359ITbKpX7zu+2eKvakkJnAmJyxLKBqZG0xd0tCzIJMscMwzIknQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XahYlJXF;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF705606A682
	for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 14:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF705606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XahYlJXF
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso11880185eec.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 06:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553609; x=1799158409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7LmCQPyH5CBOeBIZ2TVPoZYwe1jNDxXLOEO1hOMZIBE=;
        b=XahYlJXFcZbTRBu39PJQNKV9KMOMtDG883Y9YOXYLi+rfg3FdvDnPT3WPYjIFWY2l9
         j5cWr53GttEmLaNJs6NVkx0pdMf8Kji7wFrlXHUxz1y9vzRqV1xeyzexRS048njvByt1
         9CGms5l8eDq79aAQqXNQ809YTIYmv4O0ZdPZqpnvBLhIS6J1W8TKeY/dDzwf49S5NEZY
         AR+096pKOTkeA+hgDOhBUcp/Q+bNpr7XP8tyDdfvJVzq6z7xIpmLvWah36StMqkmSSFk
         x0aM5ZLI/VS21PAJmRkd9DjibiHuLL2p+iGgSdYhwxaCYmDzeFsluI4jEBp5ctG993d8
         3kZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553609; x=1799158409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7LmCQPyH5CBOeBIZ2TVPoZYwe1jNDxXLOEO1hOMZIBE=;
        b=nlU1uNk9DrWRPjUrsdqGTQ+9Ml591lhdaH+LZUwEa+yuxhyqTJZk+ysXdPoL+YuGS2
         VS13ZikIGf/QuyNA2ojQYX/S1cd+MmMxKFPVkckbk6hPut3QU39jQj+HO7qCSWO5jLsR
         uzXRJiZVPQvQK2PLMVYUWVoycfHdp8yvhrO4gKMeRG/ujsQDIE2qUuutlSZ2wxtfpUs3
         y1LmHn+Bpp6g8Esd0Z/Bn+fPM6vnRlRsHeYzwdmiVgalJOjpAoj4oRkSg9DJP8rpXUhY
         kSpk0tp5AbLBXziq6uzkRG8Zs7PUD4DW/xJofdlsCHjqE/FBkKqGPPr0pZUC/okxWQZ0
         VC+g==
X-Forwarded-Encrypted: i=1; AL+hErG5Lob3WWW+yKVP61mxdI1S437VcJbkHBIkr4khjauTsK4V5Lan5sOYUtW9DqpdANqz94ZxcwTYAqbSlyXC@vger.kernel.org
X-Gm-Message-State: AB4q+uEHCFoWYZpACQBjllgW718FsmRSxWdb8CamyKPFNF568FB0GK8D
	3SMQrQoPDm+5ijmbq/wjc0C95WYiOW1jU+pD5enTMWMwJCJ5SABGdASKjrG7Lv/74yk=
X-Gm-Gg: AZFdTZcgc/ahBXf4qBDAPniB/I4KsH1u1AQddtVLtrU5Zrh8fGc5j+/b3BXApr2oUzV
	cTNQl7kbbr2KpMadjbQ1Q3vtgDWUIoCsYgcH48IktH8uiQFt0i65MCiHidrt7QKlWdTGLWeXaXy
	dQV3S2Hh1fy2eNRAPB84NBNPbRCNMX/S0QqjOfG/1zHoAmiH9RYGf+NFsfv94M5ovpQh/Z45MJ4
	lKFKk5PvmJspFjzY1bi/lTl5NJ7b9rVzNJrbMZsn5TIDsx2o62upSLK5nvoGcn62Qxz8vI0TLM1
	xqfsrR+zwSib0K4tz2DtvbXy2PqwhD1TiGZ7GZDouduuF0bAIK/Zmz2vSsRt1kkKIJGeIiH7YWB
	wHibJyNeb6aT1VqqhHjyumh2YNXl07c6T6gW6Hc8yVFZkWD65PnrQZClOZrn0uMArZAN+0uIAZt
	vXvWT0DP0wczqq51o/FwsCcJdZqB9zUcC6eLyI3bfYrn67Fd2vblwXepbiuc55MZC3/GXUpXuwJ
	IrPqU+Zppl/wWrxkwJzTAzcNEl6zejCABE2gAEvlmm63ho5eVIn/of/KWaHGdzqQGlcv0ZhBNRB
	RXbfDXbENot+Wznr/Waaw/5QEjh+2Gf+FDbHVPftRq4bzJ0iJW+BTRT6ZxlOOMu/3Yzm05UZbLu
	m6aMvx92QcsWGk0EUl0/xsxCnd+aqygaHbvifwOGMs+uqzeSydQ==
X-Received: by 2002:a05:7300:80d6:b0:389:cbf4:eb31 with SMTP id 5a478bee46e88-38b18345007mr32389647eec.8.1798553608887;
        Tue, 29 Dec 2026 06:13:28 -0800 (PST)
Received: from DESKTOP-2E8F1OB ([2804:1830:101:301:1c3a:2bad:37d6:2b21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm49378467eec.7.2026.12.29.06.13.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:13:28 -0800 (PST)
From: Davy Felipe <davyfelipe34@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] hfs: release allocated blocks when writing the cached extent fails
Date: Tue, 29 Dec 2026 11:12:45 -0300
Message-ID: <20261229141307.781-1-davyfelipe34@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261229135901.763-1-davyfelipe34@gmail.com>
References: <20261229135901.763-1-davyfelipe34@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Hi Slava,

I did not add Cc: stable to this patch. Commit f278d04be3ac is being
considered for stable (AUTOSEL), so I think this fix should go there
too. Could you add the tag when applying it, or should I send a v2?

Thanks,
Davy=0D
