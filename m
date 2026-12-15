Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336474;
	b=r3glzrDMjur2RouWZpd5i1rV4th8YVWQOtaOPiM926T6+B/2gsMWhKtoZhiIc2s8tEkG
	 czmfJ/SrusE44E5nZ+w+nRbn8iGI+Yqroo7+rDx7K83QnG6bGMLTIqHml7tTnotIVUc0l
	 qE6aPX8/D3Pzrp3zNRgwAirkO9XKZzNou2/26aDxt7Hw8Cp8Sc3+ch91DjrXREvFLD1st
	 VtFxonHW1SFteLHcPlYuo5JlLLOIMyc5yj5R6lSe8hzdk7WEiBuTQksHjs6FgFlJNfU4R
	 ePZdTQ8nQ+rDwIE1i+ABuiKnJ6TC17Lw/Oc5nxe/S/Rpxyob5q+hyt3oYDyXePZyU/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ms62zdx8IyKDpXH5dbG2uFNqWdylhOCMbpWdBuJQ53Q=;
	b=LtgKcjCmlddKCQ3823isuaCN/LEnjbV6KmOWQZ5MnxGA+MivOFMBj5lQ083U1E7oXMOG
	 VHNdBSr48cL75eYxlaXezEHwYmnvwABjQsaI5cOmEa3Epu2VH7S6SZr6V+wZEnAcILbY4
	 OGELx88EjNR4iL8XLS+JcUTvkQOjZu4Xdijr+RL3qDPcpCbFrNhAWTup0agJmM6RDS1Tc
	 UJXPAn5igO3vxMiscSNwz9dhdSx2tI6cl2DMwGRjJrLiqpaxGBLon+UFQT5a23HEb5gbO
	 67AFMYScqBsnegYTqeHB2trwNO5t/kmy318vnZUQ/Ew55Cx9YcKizDsCjD7RMM6fGHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJdxbzu7;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A0D1606A31D
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 12:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A0D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJdxbzu7
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so833747c88.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 04:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336473; x=1797941273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ms62zdx8IyKDpXH5dbG2uFNqWdylhOCMbpWdBuJQ53Q=;
        b=xJdxbzu7flu6NuMM54oP2+LcNKAWBtOVo5BojuvABw5P+QW2YI/UDEb5HladCqp9ex
         bGiuHAHGreE0kJFUD4TKNoZZ7H17iT/lbwHU3aH3EBP+1RbnN2BBAZ6WfMxcJTIT9hHT
         U34bSytJNjOgrYXyynDmjfOYctoHyM5DnhRo/yQQ3yoWlAov1XVo++p+a9DQ5SkxVmNC
         ITWDf+xLYe+Akr1Mr+O1sgQr8cRpkmq1YvYoyUCmhxly4KCtI81cCcUGiJr+6nI7amS5
         uYuwsEPRPZpa8GoKtwtk8/SyTrbBPNYKsDejw/uRpnnSSTDzjEUo9CEwDAAwIQqLIOVe
         8eKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336473; x=1797941273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ms62zdx8IyKDpXH5dbG2uFNqWdylhOCMbpWdBuJQ53Q=;
        b=JILZMv/lZloqQ3K90gUKQCpNWlsB6oAlsrg6Wx81a7zFJaiyiPyoh0COJSO+nAU6hH
         yk3Ae3/KmAbMy2gken+S9QRUppIbrCQMto5uIu5uSzZ4ZdkrpTeJ1NDRqtlTUdnvNnTV
         2QDyPpVxT5kDLOZ6/uYy033hyRTZ69mnZH/Zx7OtHimKD7m+yCg/BBk2p08FFIwgz1RM
         l6m76taRMdD7ID0DB+cV3ycWCMcARUWNkz0e46j6K1KNyz1xhv5wJa5G7a8+lIg35LlT
         V1CoMOnmtozTGxMe5NcKo6f4aX8Tjl/AbAlssEyYcKi2hQYCvv/3d4cbp8TJsMLUmv3U
         gocA==
X-Forwarded-Encrypted: i=1; AL+hErGW4E/Av89lLhAkTJoHC+RbOVXVnm2XNNlq3oRsRIghrlMZmeeNnXFxs/y6HEcde6NGjS8tpRTknhRVHt/I@vger.kernel.org
X-Gm-Message-State: AB4q+uGleZENdwe3aXZviZpMo2Se0OwlSeaxK2xZ1ZKmuwnVVMUytACJ
	Ub2rQYX0xmGD4OoZbhwbMzcCwQdJo9yEg7fBTbWFNitJr2UAu8dWJ7+U
X-Gm-Gg: AZFdTZfVTAm9dv8S4eA0vdWrggph0DlelXxrJ2/fd+FH0Dn8CaMEqc5pDjNwlppFd4E
	zddicO5OwhnapECDpl+eDjrV363S/JlpllLobCqSjfj0WW5ZqHO5JHN3a6BXTrf66dcgb19QLo1
	vCteAxD3hKsvjW+gCO/MXbWkO3wf/ECiD369CK+LcrSwUK9uPRQgC+fn2eg6FEqBRIe+C5vyFGZ
	qEfAAUi/p9E7LxZP9VHMqW9SOjDkXoCavH514qywWowPeYZ56vaR83KcT/eY8ozXAr/ytylAw96
	5zK78d2EOCCwdEN/NOI385jBTmafUVAbOamvTq2tnoxN3ZIswqJGcy+o13WBLg0QIP1gUoim2uu
	6oS7W3G4rWNCEo1wT1u+Z6d3OQcYZV04NsfIIOOlReh9okN81FO7jiMsQhVsE8YYXM33I086YVF
	pmjzYIYqwO/n770Il/TUzJSxjjtLgCeUP2Mttqu6784kVbm2EyQieAkd8lVEWKLnTgPIsWOibm/
	L9n18ciRlhfkM78CSWMEUSjibItJNliLdG2eWKuq5r6xhd3oE1DVJrmBRVtz5Htwo2BgrbqGHxV
	baxQek96C8118gqmRa0l5eZ8+Xb2VNp8BCGkM+nqsBw+zxrRUthODpGc9q328JG1xQ==
X-Received: by 2002:a05:701a:6982:10b0:1b7:750e:6036 with SMTP id a92af1059eb24-1b7750e6214mr4405428c88.12.1797336473360;
        Tue, 15 Dec 2026 04:07:53 -0800 (PST)
Received: from localhost.localdomain ([61.255.248.240])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm3680062c88.5.2026.12.15.04.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:07:52 -0800 (PST)
From: Song jeonghak <thdwjdgkr123@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Shardul Bankar <shardul.b@mpiricsoftware.com>,
	Aditya Prakash Srivastava <aditya.ansh182@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] hfs: keep a corrupted volume read-only on remount
Date: Tue, 15 Dec 2026 21:05:52 +0900
Message-ID: <20261215120552.80489-1-thdwjdgkr123@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <d2309ff773f9a544dc462a21b848ad7baa24cf37.camel@dubeyko.com>
References: <d2309ff773f9a544dc462a21b848ad7baa24cf37.camel@dubeyko.com>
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

Hi Slava,

Thank you for reviewing and testing both patches.

> While testing, I found another issue in hfs_reconfigure(). It isn't
> caused by your patch (the base kernel behaves the same way), but you're
> already working in this code. Could you look at it, as a separate patch
> as a follow-up?

Yes, I will take it. I will first reproduce it with your steps, then
send a separate patch based on for-next that handles both directions
the way hfsplus_reconfigure() does with
hfsplus_commit_clean_volume_header().

Regards,
Song jeonghak
