Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797641915;
	b=HZWPgF6NoKblz43onHOwkRtvAe5vanFd8YWj89X94MZ41N7+ytV6KhcqqWMcVLp1GOM5
	 zvvHAJOhzhcbI+ZeBzqqOvGIgSXi0C7upeCsYuViCVPLuXqZCqqK00uZec9UErATGGJlz
	 ArLPftUdHCN6c05ZWeMRxKgiwNEbinktmn5vJxxQ3ThwwJkHazhCzdY94vnL2JYkB8Bn0
	 pqfy6Fo4J5Ekvz8KaABIo2eO73WzKv5apKj7xGlQRHKr9KzeHUcmgKCFqmBIH2ru+z68+
	 eQklrJC9UnsPhNvtfqVihmfE8F3xUpTGlM5P+ZkXBfOWk4/ZTI+W3e5i50Jbmts7wQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o7VtjJdgILPm7olWfsZS3lOPACBNEv2uAAqkNvtcVKU=;
	b=CYKAmouqeWDRRGNhzxbHmKA4mDADzvl3sQTY2CuRdthKGaOaaO0t8o5cPvOomPesbfM6
	 ZCPhu3j62SwhftFngTLNaVR42fOxB/Ls6XyXHH3QUaKU2UkG1G82jbe9BYi65dtk2onR8
	 LXP5Wise0sqxL5UN33jWhwHDKjVB0UGoUsQVuwl/oMB6G2wsPLFuRiCxMHvkQLSCurJK6
	 Y+enCqySjUmlIbDXYyN8p862oDeODDSe4u2aCFTpekRswzIjhZR4oweVmiOjIyX2qjq3/
	 T0d7Zk8dfblT4qBVGyFl8lzvBbf8XzXG7mAKLdu00tCDrx0rWs/wD1/4Ck7sb/1UKhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDekgD3V;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54C7606A32F
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 00:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A54C7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDekgD3V
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-93a40a9a01aso151692885a.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 16:58:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797641913; x=1798246713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o7VtjJdgILPm7olWfsZS3lOPACBNEv2uAAqkNvtcVKU=;
        b=kDekgD3VLJcqrzhHyrsYh4RCR92uIHQPTl9FCCi1V3pp2rfotxCHvFmMP0oOj9E1iD
         YAMjl4Q0WRj7qpk4Spu7WSChU9/2I6s38BOv3+tfGR89Yd9ROqOwSUTr2KqA4Qzga+vg
         4RQd0h0RfuYj2B7K98nWV1yc9a3A0QVKTZw4Tmjarw0K+xp/u4+9HKkmsV43Djj7G7tb
         OsrorN3KSnJ18zpZqgyNQhPH0rzEtzmLEBhoYSLdDjNqImySlM3wCzZNf1FkXrP0xfBe
         0MEnXmIebKBn1+3Yn+Zs8CDMQgh100hP49+GsEP5E7Ip32Tye8Q+rIs9Pyhc5WiL+X0g
         Zu7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797641913; x=1798246713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o7VtjJdgILPm7olWfsZS3lOPACBNEv2uAAqkNvtcVKU=;
        b=t+eyRhGUu5CF6QiMJ8tzQKxcNMA6RntWlF1t92GW/2ewGAm8h1SGMj68ycuptaMcMV
         dzHcSrWw0HFurK1CrYd4pY9stFCZ8nnT9ufyK2nQOs5Ywl01t1t4zikeY/RShfF0wSib
         CKycrum1LvUXCu0eDK4CUcvnEa/i+gfJPgi/ykrIsdeGw8NXpCP3Qk4z8zaIcxkJd2uG
         5ZvaVrq5ckwNPDpYjHKpZNTa+xwRdBYqW1OomC7xnPX9q29rAWDDT4JJ0hNW9HNKWAkg
         qaws4JoOZMnB586slWvRbiHlnWi++EYyOJ3wuwAVkj4J8b7g3i8WE31EFvoxqBzkYWUv
         sOtg==
X-Forwarded-Encrypted: i=1; AL+hErHgRDUnhxeNMxr2yZ7ImUq4lEAFYMa45+hqhKtwmrSaPaxXj3nmydDRLlxZJUeEtpUh0t5KJDALHkaxoOUZ@vger.kernel.org
X-Gm-Message-State: AB4q+uE3akyJpGdoXKDavCD8i+cqs6inD2K3pX3NOUYalleiT4fPKeRD
	NJqlN5+92sDkjeUzPpBff7R2v1UwjMznlN4D4h5LpJ55YqkNnAmdgwmB
X-Gm-Gg: AZFdTZf4mzebxTymceSSucgrcbl57lmOwgKLW8meiJqibyhWoJZevM3+4kTRSjSQDCp
	bm+M+yCLt5Pr0dQcK6MvlgjyUeb4/YRindRsBJizF0H4HQ0WjPrd/KNvgKpOYSbKL8KrQCymYtv
	b77ufefbcSjHsifSYItui9jjWbQbqXz0st1ocTSfvmH8REReaOhLB9JQYydQk1QUNwhnlXf6RgD
	aFrcIreZMAq2xYZ2un8ASroewRt0XGQ3MOIICk/EM26n6A1Ywiz46+oDgeLRK0ijTZkXtlry17G
	MCfCkP9mtsl98qxNURepaDLOtznSuFx+7HuwQ4mVXaEpqsRPj0xsUysYg8TYQjb0NllBVutE2dy
	a+temA8pmTZxSXL4vfyT8vQ/N0XK5CHuYFT9s8Iu4WeJekJNo6nQX2kVFMm3xSkT5u3+Ot7ZSo6
	rOdhqnHvvq9i1Ycx3y+JTStHwMaBqfsVTMzuAQQlxhVRHel5EdEXzVaqdUz6RfS7U3auwKyPxkz
	1YBXP4xbOT5JyNcilZoSBMQnnAMLUpM7dAXLTJwOAz/st1R0Hx3ZW5xPvVe7CmhkYLhtCwt/rMd
	0hF9ZfeRFZXrUam1TWtTXE7mdCVb2O+FbenS/EUphq6NiPJ3TvBQBjaNDE2dIY2EuZ+mRaQfVoB
	JrFVDWWXrl/Wuzi4EOp+IHtX0Lsn8wKfPCECuY3QGM28f9eizsdcFz6Rs
X-Received: by 2002:a05:620a:bc6:b0:94c:a0c9:4daf with SMTP id af79cd13be357-951df42e5a2mr56949585a.31.1797641913609;
        Fri, 18 Dec 2026 16:58:33 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dffe1709sm16925785a.37.2026.12.18.16.58.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 16:58:33 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Christian Brauner <brauner@kernel.org>,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fs/ntfs3: keep the current mount options on remount
Date: Fri, 18 Dec 2026 16:58:29 -0800
Message-Id: <20261219005829.91429-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261203212049.31360-1-evanfengff@gmail.com>
References: <20261203212049.31360-1-evanfengff@gmail.com>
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

Hi Konstantin,

A gentle ping on this patch.  It still applies to the master branch
of the ntfs3 tree (6ad211033e3e).

Without it, a remount that does not repeat uid=, gid=, umask= and the
other options puts them back to their defaults.

Thanks,
Yifan
