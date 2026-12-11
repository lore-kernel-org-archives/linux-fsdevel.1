Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014058;
	b=unj7FZxPJ/LyyUM7xetHwA65alNyKuSSF3D1psGotV6zgj+CGRUUEFmIe2rz1v7NIHjM
	 1PtkDEylFs3jSkef0a/ubjpn/ix+DoKv0Mg/3bef9oKdAKEgIqqHcRqxTVPzWSp/H2EYA
	 1TZWzDFZtpAQguSFK1atGtmEbzlj+psEVvpBMyyAmwsH9yUlXEqAUf0BXCdKE/TIWeXhE
	 3VKKW25bMeyzlS+YjrFs4KD19RTS5f86R+vGTBAkyPTuRRVYexURVYJ8zmsay7KrAA5Nk
	 SW7tKJoMGf4QeRskr2LpnSpt4pE6XGyM9AkknsTqCWP8drPER1ahm1gAksOLOcmHssQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=ex8TOa68e/HayWY9gdsBdkjW1vsjrVwYi6gqhUu1gEc=;
	b=YsNEdfJw4k0QfbQFufriLVrB4uieX6Lc+4gOcNrM3wTEBt9yVET26zfc1NnB5lxOV4af
	 ABLyVzqS+slDZCpe7tS3dm+z6J2x6E47ZPLer+CGbNt5hBZSYkjLPfJENXHvsIN5No4Ez
	 wcvG85sOir8kv7VQabIaVS+jjpRFBsZU7+amrmcVX///ZNrQv0xcSc2HHc4UF0dx6RYiE
	 9/Rjj6hZhP4W9hKb50eRWMckmIjSYS6ATkp5RLRE2KT8YkwGcqHIeIgWuE7yzx5HbvwtJ
	 xq5k2UcJagNhQkiZVNg7cedop90/V9cdYGPBAUuG2gOnGFwzs/FPjM6jHqq7zDGOrUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="v/6VOyJn";
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAABB606A335
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 18:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAABB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=v/6VOyJn
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4d86f5328so10801977b3.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 10:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797014057; x=1797618857; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ex8TOa68e/HayWY9gdsBdkjW1vsjrVwYi6gqhUu1gEc=;
        b=v/6VOyJnPMKf1RjjYEzptzf5OKGL0RD1yeIrqRjKlXKrLSH0a8cCKMAgYWTBnfVWTl
         MH1KxBN0eDLwvHkJImQcG0eLP/jLdUpJJoxR18OKLdU2FRXtNf80MhdfHeBr93XWuOyy
         OocDCRzU+IDvDMErE/6rEJin5yZtEpITKNTMI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014057; x=1797618857;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ex8TOa68e/HayWY9gdsBdkjW1vsjrVwYi6gqhUu1gEc=;
        b=DpJ/Dp+XIiTGCClJJb1DoN0ywn59/bGGexc+YXGoamc+XNSwGCv/PsMBZhwQapxz7p
         /m/cvRY0bBPlOH3N7OhwRuzgVG4HhaJESmhprD+fmYQjvNzh1OFMYt1yS7wfdICDiQ8t
         enj2DyD9yaAGBDBqpQxie9QMQ/fPCeRV3g4rUi3sAxCIVYWTanLj8O5cBeQv/bgzYEZi
         iZOMPxeV4kiK3gSNqhbogF6jq8jhrIAPZ8g0FtHtPMek0dK5qYw09CfWhrA6IG7sjvp0
         nrLDe02gUaE896UZZDGjnTdT4h93bZrL12s+CJH5gLvwyhFjvwqGmtE2T0sgrKln5BPe
         /+Dg==
X-Forwarded-Encrypted: i=1; AL+hErEsel1FmQjlE3pgJPLi0/GPAX86bu4vXu2x1KzTMTmB7NU85VY9peJKxvgCQCP2xvHdzqVW3ku6gUPZZqGp@vger.kernel.org
X-Gm-Message-State: AB4q+uFQg6Fi8O3JTBsTNzubg3Lp0nlaD3jKhxVtOJSu+rY9vcKpkAoM
	nCcLALRSmHzrCOy4usyBz+D9Jdfj7mI1hNOmL0VE3BHxhmEl2pjuieoF23XkYfUdRgs=
X-Gm-Gg: AZFdTZfrcqrbtBBgKdJkXL3itVXGPUxXPPC1Mf+URnkSFQb1WYNsmgQYGrKWXxqLgFT
	0IQe7uCzZgNHF/XlHV1PDIl6xxM+F/KeRoXP+tN83FUl97rMRGNYpdzYWxoqsqlrv3F/TibxGWP
	7JvWUnvJtIYN5gExSD3s08byaDo6xJu/EBNUC9Hx4hG1C/M2NM8QWlBtTpGsoRjBh7RakRaeSI3
	p3CFo6GUAs5Cpry+ZIWzyEIcueOgPohstN6jDEo/h7CrxV8XkELWH9LfjvNs1JvVNQuoImdGuNX
	aeQVAc9eP24clRZwNeXN9a7+oScQRQa9PASLm4Tv0IuXY2Lfq/qkwg/0Q6Q4c3thXKC5enycSGT
	2DHGRh6hc5iVroLK1omyoAhfct+5kHLNZpN3DbyrShsKXop/Xj8208jX/tmm+A1mxEsYCmSzJyZ
	rIcdD7c7LXm33PX1h8mK6x6lDGaQBkPmyJjpDQrK0Nxhxe5uPjN9/BQ6+4lkUPQt6gnEyOaICpY
	CiNUk9Z5gdvoPJio85ncCl1pS7li6Wy/Tbw7FjX9qvWaFnNBdV4zMv4rjjaxfCQmpFSL3ImGr71
	Vd0suUClI72eFl3VQa51RbNcf28F8gkBSr3neXrfqr+/xquqvfekuf/sIgtdMIupVPrC89iTrVJ
	qkVgi6U7dr0WPpMMUjn/QHOHSHOQpjiVkFkpbtkLA679Ts1kO6bEtqZvlz1/FXVDCVj6yTE+9sW
	XvWJnJqNTQq+lSA1L9XmH9WgRlWSiuAERgczzXuMg6GjOBw7wXIe1RQjqmDqcabg0zGiIgQfnZu
	pkHAHz2vBFURGgeRtI=
X-Received: by 2002:a05:690c:ec7:b0:8b4:dba5:f12c with SMTP id 00721157ae682-8b75ea9953emr21353627b3.28.1797014056744;
        Fri, 11 Dec 2026 10:34:16 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75eb959a9sm13793167b3.20.2026.12.11.10.34.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:34:16 -0800 (PST)
Date: Fri, 11 Dec 2026 13:34:14 -0500
Message-ID: <cover.1797013080.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/2] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
To: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    linux-fsdevel@vger.kernel.org,
    Petr Mladek <pmladek@suse.com>,
    John Ogness <john.ogness@linutronix.de>,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Document the N flag in /proc/consoles, and while there, fix the example
output and the description of p, as John asked.

v2:

- Take the example from a boot without an early console, so ttyS0 keeps
  its p flag (John, Petr)
- Add a patch rewording the description of p (John, Randy)

v1: https://lore.kernel.org/r/5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name

Chris Down (2):
  docs: filesystems: proc: Document the nbcon flag in /proc/consoles
  docs: filesystems: proc: Clarify the p flag in /proc/consoles

 Documentation/filesystems/proc.rst | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)


base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.56.1

