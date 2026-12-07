Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796647290;
	b=opCiwmG8aZnATabvYer2ZnlQgb5eXW5fibMIskYxF+88eMkjfs9AZXnbIgWWZb73FoHB
	 RgZptwemmbPTYhODe+xXm+ak7T2aTNt0BfJPWV+QcTBmVNiTBupvWnCP2tKugE5LQodVP
	 UbqGOCgXQCWwOyuyD4FAGks1oqJhhtxv5en8ar2MJWFGgMFvBWMq1xDYapvaXmm9yU3sa
	 n0GmDNnKYl2JbJrlUsbCeDYlharN1fwNK9Frh0pY9iSevcAUl+cUC3SajLl6SLTV68ixs
	 yEJK2hsk2XNPjF5Hfy3QAI1qYFwHqYhRYE67vRaH45p9wz3apB9v7MGAegx7bbIu2Rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Dppf6rhfhEPdWZbqD/Ev89W87ODKSPhv6iAtJUgIdqU=;
	b=0zjizQn5HVotReOQR2/IwRhnOtKJG+ewMAHAyGeZJ9ptqj/jlDYKlWwGhAKBcPVdAGPS
	 fA3Ol8Yprc6akx8WDqFjguZe9OO5d6j8FqNgAOkUvEz8hzSqtgIOupJWtk/U28FdEaB4S
	 XKCbu8XrakDczM6B+kJxT7t7jQuJ9gTwUmEMMWdEBRi2SQstf1ULInY/FbInBOFCSdnlQ
	 tnDm6g0NBnBJ4TVyPj04KRIsz4hEor2Vz8Tr4XtIafagsN7pNcIdql2BWBl0PGExSs3MB
	 42VKN2/JdJD5Q5Yyi7xp9mqgzzMEZ4D5lqQYharzFFE3ZQffw1SM23WLEAseVS3KqeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b="JspzT/IK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744E8606A321
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 12:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 744E8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=JspzT/IK
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921365696d9so23888796d6.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 04:41:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796647288; cv=none;
        d=google.com; s=arc-20260327;
        b=a+IPHzs3/kktLcNPANvk0+hoC3NRSM9LWCk/CbOR74QAjL3IxLA4qfqqLW46wq2rGT
         UWuvGmn5bMeHIL1N+A6LB056rK5hIvuGtGzoFlFNxCKObq9H5hXbiAwVLfj0eQvNyPgQ
         iv1otx0Tr+pWtJ48kNPOmwyTgiekl+5igoLvP3dZ280/Vz6kIq5S35qTkm8T3PMOhfz9
         ZR6MN9oU4NRXQy6yEhkkvAgEM6oMf3EZlDM13LnZkAt3lgCQFL3ZUNVv58b6lJSL7HV8
         pnPz/wwg2C0qfSBIJ+pAkqV2GuKIYm6d60g9pUc/O2H8fMXJGsUlbklBNMPsGyQwwkxB
         d9aQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Dppf6rhfhEPdWZbqD/Ev89W87ODKSPhv6iAtJUgIdqU=;
        fh=toEyALI2G88nYjUwdh9ySMF+nqevRZxuTl2nYd0n0Do=;
        b=sAUHstUbvF01eXfWLZ8FsLIM/4uPvhVrqiTP6osVfcmaHBeTmAd4pg7bYbCYOFEJP6
         q6jjVSieEXyaAAY0UQYNgfGJfEhmhhhZ65KPRthdkfHkS6ffPm571eTsJaVTSYPXsZWO
         hfuKCWcrNT11x+oW9YRbFa+XJIyGI/GSmZUhhyNK1HWVgDoz5OAcrMURZhPp0ju0ZwhY
         RHFwswJhoztrpWcqVL6+5lhJOBBTI3tS+HUpB72MTgUKWyjWtc4M93H2+Yr0XE2FG9vD
         +Aw56duDBAHhmOyM0FmtLKs/XOOCXZsBUIBLSeyW2RkhvygxFip30DBQECIDVNT/kTkr
         qVng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796647288; x=1797252088; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dppf6rhfhEPdWZbqD/Ev89W87ODKSPhv6iAtJUgIdqU=;
        b=JspzT/IKJbHzOyI0IJh2MA6yfwr93xM9zSNwRbVjVkLD6uNW1P3sVa7IJ+RAk6Hf0s
         6xkWHLVU5h/cvfzpUwnfwspXxirckRoNjSWyEaZOKeTZl9MxAWMoEU+BsN7zIm4UmKio
         6RKZqjol8fMQ3rt+dGFxI1myf/Q6FbXkIS3OQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647288; x=1797252088;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Dppf6rhfhEPdWZbqD/Ev89W87ODKSPhv6iAtJUgIdqU=;
        b=R9PSm1ddopLalVKBnltOeZIy9KNEnUh4CDva5hnLVl9lMJFj6cfJfdPTNVeqNSN/Xc
         AVifkpjCBq4gLNR31A15Yr78valbEWeX53dclQOAJvE48FBMSNhriGMUZon/MrXZAoFW
         HNjXdVmQyznILKeSKmjqXSdjlFVjK44opT5OvHziUufuOmLMC+cZxlfYPeUZ0lPYUivS
         gvnRJRbdwH+c7bFyXypSO/UdwOBEDpjhpuxBB83vsRBGp5G7vYrRDHeY9RwZHbv0NaEO
         jJrjp4TbMNsyWCFyuADRGYJ3+rFs5ORS3sX8bpWJdoSNeIiegvxkZqeEMwk27ykM5AFY
         vl8A==
X-Gm-Message-State: AB4q+uHbg1BPG7s9ucgnGemCc2FYOCmV1ohmC5bU99JW8b+dEidZ2rYW
	/JTtaDFFaVE7IaqruDnGO5695gk822yOb6QX+MpTvnuuea5/MaD47u4UO2+NdJE4ow4I9LUmjBG
	QxPxJhRY5A4twiuqSij8vKzuxED82O/HTlsg5R2bdLw==
X-Gm-Gg: AZFdTZfqSjcZWk3OYncjHPIg1GY1SRCpY74dTIijfyozVWKSMa9ecYJe3Hw+f2DDTE5
	+7b3QD4tpQUth+uj+7jx1zsqLmaW037w1pdv+paSj1BfXavKE8dV7/y3h/MfgGvTDMARRIFJoJ/
	gnln1GObuFOUfcw/qua8gOOtZmbpMswNlPQxPD8Nr9YYyiEs9zK5t8mE8AQiM+OCxLxi2COB/Y0
	4uXxazP/zSbGzJnglt72CirvJZVNJehr0XRso5EPW0L1ALcL0WFyYjBmjKUx7VGD9ptSE+Egd/5
	3rOT2kroYbiyfe3bzMcxHX/GGhTJE4XCoeJ5LUICTNacW/WF5wn6v9rIbFUDBKyREdDEmKJP8h1
	7QphMQeHcF95M5kUMCJlq0ZWUh74BX/Krk+QVrRQgro69YqWDT7tsKT2Hku+YWblCBjdy
X-Received: by 2002:a05:6214:85d0:20b0:922:1670:2f2f with SMTP id
 6a1803df08f44-92216702facmr41926876d6.55.1796647288461; Mon, 07 Dec 2026
 04:41:28 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-work-fuse-userns_sysctl-v1-0-80c8613af5f9@kernel.org>
 <CAJfpegufBQJLKXgTMvU07jBxp8=KatmcYvF4uGWy-4kxTDOj6Q@mail.gmail.com> <20261207-nahaufnahme-dezent-lehrstellen-4bd38b141ad7@brauner>
In-Reply-To: <20261207-nahaufnahme-dezent-lehrstellen-4bd38b141ad7@brauner>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Mon, 7 Dec 2026 13:41:17 +0100
X-Gm-Features: Aa3M54oVr8fstAvyfDwCT8bgupfMhAz0mQTt78N35iM9dW5pJOfoKtCZ6AOwPjw
Message-ID: <CAJfpegtjqzujppWVbXUfGpCkYyuGO5_+EdD+-c7T54hO4G8rzw@mail.gmail.com>
Subject: Re: [PATCH 0/3] fuse: allow to refuse mounts from user namespaces
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, adrianvovk@gmail.com, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	Jeff Layton <jlayton@kernel.org>, Amir Goldstein <amir73il@gmail.com>, linux-doc@vger.kernel.org, 
	fuse-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Mon, 7 Dec 2026 at 13:25, Christian Brauner <brauner@kernel.org> wrote:

> The thing is that I'm simply not clear how we can keep up with the flood
> of FUSE based exploits against both the kernel and userspace. This isn't
> at all theoretical. "hangfs" is basically an exploit primitive now
> everywhere.

Understood.  I just think this is

 a) too big a hammer, admins will set this, then realize legit uses break

 b) achievable with existing tools, (LSM, if plain permissions are insufficient)

Thanks,
Miklos
