Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437636;
	b=XKEF9vKvzeKZqo/74C8CS6NP1XL/x81upJZtDX/VmJxQoWKGiX9qOqJZ/IgH1s6JHXEn
	 9DiUK8zmChaJfMdU0Y4RUvpsdLO0d/vrT7mwO9qMSh54V+nnu71ShnMnq6gidr0EaKlNe
	 Hzc1PPzNqjvfhzfCkSgOBj7LXSUlMKlyQbGFicLh0yMGOJwiJEW7lxdc/lA+ZeN94hV84
	 4+Wy70qKvL2eUfRZKD1roXacH0ydNkKZ8IlPEveIaavFNw3/vV4bzW6ydj1xoe1JmqZ2P
	 OCd2hdgBKZa/aM3veZeyoCHtAGbyURXO+J66JIlEmrX/pQ3U43NwbhLmPppD/nq0iqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2bMJKhSwhjQjip6x9Sd6/1DryDRLmHdXV+d4AyHtqsU=;
	b=CM1tR6qUfBfGQw2JQaraSoidHPDoxunzoLxjX03WaeU2Gp6ifNfxuzb22kmLbxkF01lM
	 sNSPirK5pVprpG1fyjSlcJjM2DUfBIa9tsbhJua7BszieFiQX3HCmOGgNuqRmZ8ofdpoP
	 UyLwL7gtZsgfmxjomxr4AgjufFGiNDSnZDHWeIHMY69qsQskWj4K2zMXfaOAozh0M6nrM
	 hO1JAXzLlC/hEjj5445830lzVPhmpmkHYW6q3NiQAuMoMBr2ziyRYx4c/3iPXdcwuGSAo
	 5t1/SCPOwYpi/bWX8YsdHF//OAgyutk2ma9gAm1plg6uwEH12sUEYL3LyFlwkwheJ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y9TLjcQV;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FA4606A68B
	for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 06:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8FA4606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y9TLjcQV
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so7796809eec.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 27 Dec 2026 22:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798437635; x=1799042435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2bMJKhSwhjQjip6x9Sd6/1DryDRLmHdXV+d4AyHtqsU=;
        b=Y9TLjcQVL8CKmbgH3uUqWMCCoh0UrW8IEFuBncoC6Z81U7dsCF4+KRUkIoGOwWc0XU
         NSGujxDa2hpm+8Pu8X0K2XVbydpqjSkpy9eb+3HlBYFqinNu5ygQK2GTFWrrF4V1S0S1
         h/1BxsqmTh6i2wlolztvssKyMbh7HcIb+mwCbCycIE8ThgM1RbrpFGARW/hqKiXIMw1p
         teNzBdEtB8FGzcyGuF7O4y67eiZ+wy+PMqyUVfIIduXGRNO5uRtzHgepKNlg/TOqlGbt
         EI2GBgqZMwUETijBBRPhG8lp3egkPc9HR9ih4UGeZHmsfyUL9HjrVs90Vzjnom8qeb/+
         QfHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437635; x=1799042435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2bMJKhSwhjQjip6x9Sd6/1DryDRLmHdXV+d4AyHtqsU=;
        b=yIxr6apzmBiawiHbro2FCPcPKkK9eyvpjDnYRKjG2Do2hlsdhSyrc8S8ndNm85Y/Rv
         t70LrJ0V7Bg9eoZ7PCW8FhYcsYInH/gWxfNK8d7dGh2JxUeHGXGt4+uAe6ezgtioNxpW
         ZQC+F0VE0gtuwIMv7IowtV1xczXxc83KOHkSYfi53w/04atJ2ShjxXC3+RsJ3n45/vDQ
         brceK4eDs3VA0zz3VdxPlIGeC+bJqG0r9R6v+axFH3ofonp4w31Jthg4kLzjgNTm4MGH
         kpyQmMUp46JMY4WGdAL2qmZArOVYCofl+5j3YNzlAVRKUeJDiA0IkOPYWMzgt8SjoyfA
         15/Q==
X-Forwarded-Encrypted: i=1; AL+hErGISLQHSptW+G6tmoxOq5gHzBR9ZvRF0o9xf0bP5zrlEuuL5CBclxeInWDS67f9Jzlf3bDARWAt4qFENjDz@vger.kernel.org
X-Gm-Message-State: AB4q+uEsThHg2weF57DawRLOP9qhto2E3JtCtQHnAD07T39ZStDwXxPm
	mZi/dlf0En/AD7dvZ0w1wvh/Jxcg5I2LVqdhzrrmtgh4zkhJUDkgBsBn1r78
X-Gm-Gg: AZFdTZecptjR6RnJPTzXGb83U7zIg1MreDCEh9LiIkZDq4V2eZ2ywwbMaAxGkehVgp5
	irllfCmOuBRqequ5oK3Cz+tbf+3GTMigHPOtCQtspQk+cPH5FByYGK0TLl/2Nr/+HXYXIqMCyQU
	EEHukIExlLrRqKZ7SmZF2Yg2bqIguZT61OFz5e9kQG9LfdoG/9OszlyQ9J91ScT6lqQ7dyEoXcQ
	biYYy44bHKcrlpTZRZHSlFe+4PlhZ7Su8Q7u8OC15Jalpy8C/OkPXc8FFL/AI/Qsagv+xalExRi
	ZOdttc2UpfKBUpu1QF/T5A2sJPSK8bC1fCo94l5ELb4jLOH2O4aNx2SlsJnJJVjg4LQ/6ePANLs
	GNu27vR1bOec4+nuAof1/uLY5RlONxtqLjjhQN3t0ft21wXV7wKzLkgzJcAjum9l4FC/nzckklD
	YtpW8P/fRkn3YkXaTdi/R2kBQ7vDKjPdPYDHtICH1XV7ictDmVvyc8hiN9BZDgKRlutCFbztaNi
	eIVb/lp9YiHhnsUKfIoubmU+LWvohwyUsH7vGot8aAgs5X8MP2WvyPcUk/dnEz0/I/yW02XZUcq
	Y80qVq6G7H+JiYr112at/5WZNCJJcQY7ycWPWH1KvZBFjvZN+VxDk0GCp/dv5KNkHLlejOFDen/
	1VjCfbs8EtUvt
X-Received: by 2002:a05:693c:2281:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38b181ec751mr29283855eec.3.1798437634768;
        Sun, 27 Dec 2026 22:00:34 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm33779049eec.14.2026.12.27.22.00.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:00:34 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: jack@suse.cz
Cc: amir73il@gmail.com,
	linux-fsdevel@vger.kernel.org
Subject: Re: fanotify: show_fdinfo() can self-deadlock on mark_mutex via iput() of an evictable mark's inode
Date: Mon, 28 Dec 2026 15:00:28 +0900
Message-ID: <20261228060028.1839031-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <5kmp3powphhqt2cvxiiowlsy4z2q3p5u4qx44sdeek5cgc7oii@fsw4g6jsfliz>
References: <5kmp3powphhqt2cvxiiowlsy4z2q3p5u4qx44sdeek5cgc7oii@fsw4g6jsfliz>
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

Hi Jan,

Did you get a chance to look into setting i_nlink to 0 for pipe inodes,
or dropping the marks in dentry_unlink_inode()?

If it helps, I can write that up as a patch and test it against the
reproducer. If you already have something, I can test that instead.

Thanks,
JongHyuk
