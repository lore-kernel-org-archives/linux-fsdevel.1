Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797617466;
	b=XJCB1ik6u+l+kulU+ONrBgboFNwRYmC1EXy+sAJ5jF2nAQqlnZBIXlgrxq/hxic7cmAF
	 dsvqS+x8u+O006kAsjtExwy1VdTlsfdzG096dLRF1myTE4wI9OjJ28YswwTfwehO+6UAb
	 LgkWVxITEaALZ1+2CACIBa/MhBL4jEhen55XV43kkFKSUayloktI1fTcYfuFnmuHA3eAP
	 dI/s2MGnJel4TlCXax4FMJlh8ge1YSuggG1wZfusJURgg3JRMFQelUgP4gwjaNQKilaBK
	 F/saIeNrdu+UJR+FIVZYk62XJQG2qINH46BQ+kdwaYZW4nzt4VXrmyj3ycA5vmdLVGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
	b=ND9pS9jbrXkHDnWCZJrq6vM1oZnfbHz0IF/oRc4M94LsqlWPfkwxw9qzEsnJfViaXk0k
	 OUeRtrhYrV8t3cJ0NdCoY2eoy9PhCVxfJh4uoHWJ3DVHxqHsOfLzOHRdbfI3nr1Kms6E7
	 ObEezsP9lO8IQcBvSO8SCYCoNWoqlZ1aG0bEQOVVEzMbbC9jKlmcJfBi0umLWPr+a4XRL
	 Pc4yhhOo6GgAKpoesWy2k5KUurtEJODwF+2l5FRLjDXUIl2+wNUkshF6+btgificBymio
	 04D+2/0eXLYFbc9BvB1Ql5zEb9ctd7AvFatFPok5UsoUzYDSRvqK/vBj0mUbaksFWNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a54mOCL4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D3C606A337
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 18:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7D3C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a54mOCL4
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3a13bd8d7so1457790e87.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797617464; cv=none;
        d=google.com; s=arc-20260327;
        b=OmtzyRXsnDrM+u2Hs7nhaS/GJBcU57j6Ct4z+ZyuHBd/kMh71qhUKapSlAaXMrkzV9
         BbzV4c5bJt2znV0dqOEMGbb4QbvS7+oU7StQ9lYbKp8m2tH7YfT02e5xWHIrkoFZGOoe
         XkibZ0NT5YbOUgCZqG3OUVnbF24ztsrWMAL9o9YGQr33AGhIwXifRY0zetpj0mI8BT1L
         EGrQsbNXYHOnWtJh5qWYoGaHVSbnbz+zQG+ftwMUzMYhnCQK85FultMsnL4JfOD2M9Hz
         qQt1dlwqdHhCZBnb6qJDFNVSkSfKm0OBkxvD0zKGf0LZtSPYa5yYBGOel5NV7T69R7RB
         CvIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
        fh=0A+51qs8kHsQ81uX8btqaKXs6DcZ7s00nlvtaUnMt68=;
        b=hkQC12lMhvoEDKhf11dqWOJBKdtt3vqPqtGMGenNlrIpyyqKW6ESiCnXSPRdX8+Hlc
         QtB+6ssj858eC6wYWcuolDoayJpvxiZ7/aNvsEDQQdhKZv1LeVYKa3i5rGS0WyzquBnS
         Bur3D+lVqUx1SJJMq5VG9lt8Z8EUEuoG5NUhuVY6NUfJcMKaRGq0w9DxcA0Xrt+91Px2
         MNg2m2+KRShbzpTselat53H862GZ6L18H44iyKEHFnNHRICg2zG6GUjV3PLsY6JLl0TV
         Oo9w4/agwv/rNv0y6a7v6M+epKa/GbQrY/RcjlO/Qk1X7es2fTVnUCV9b6fAruT3YEpb
         No7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797617464; x=1798222264; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
        b=a54mOCL40CMb7juMpuxsH0jbf+p7rnuE0D/bqJIfo/WfCHmAoH9SHyqopPaTtJVfrJ
         /MoVS+R25O4ZKX0tRF01Q84Xd5Lr486mQB260MOjsybZ/k2SBAyAc2DoOzyFxLSaVdTw
         QWYFpSMF/K9tAJOIp+GvYoI5P2TZmmrqAmRsCnUPyg7BGwFyVQOH3+tjMBvNoeed0eg8
         +kyj1vrt7wZuaPw6yRTH6kR9lM9C+j+Jqdk9Hsdpactloi8ZxtNRsLUl4QphgoSUzgJK
         BmYXnRT+LxYPuXr2/WmI+ShYvlXqjaqoOmdOgJIlg3Rug8QoVe3vDucyNaOZves5R2oB
         UnNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617464; x=1798222264;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
        b=Eaza92dFUs94nWu93sbeHzbuaDqvYoEIAM1keIuA1Uzeeg2+PX8fKzDLhlIOlmFoJV
         uuNlgSuRAcu2F8eQoqSeU2ebi608gU9R73hVyuD471wV2hMz37ICbEp7QDPuUO8JvD+8
         T8huuLq+ZC1xkinsQupifye+ubd6QCiAGeKtpFTUy+m1rQlphI+4go0j4ROGsbLjwXBg
         PrixtXMS6qh8NoTjOqviZ/bGBEHiMuVJoUETkeMomrmIjQgz7pWMefV5vIyKCl2rMtVF
         Vck1GKy5AmgyoIWK01YmgRgBW/T+mCrdCqnGIKaiwefyMb1rdm7I5MIJz+Mh/2JFjSy4
         4uwg==
X-Forwarded-Encrypted: i=1; AL+hErEhEriURLI0F0GUlci8eu9wWifWB35qi4dlY5V6ZAa30oYyvnWjsp/3kPaKHvT2e0sjKxeOpY0W5FsGAM16@vger.kernel.org
X-Gm-Message-State: AB4q+uGKHRjxS70ceOYI+bA2wQYtUal6ciWD0ZhFOdrMNd1wtu2NZt4I
	DBCflKn/8m8bqE7YKweOxvqTcnMFl6BgahIUmO2Js14OtsTSZ/JxPmme1Thgiv9e6VuhsbZ0QZW
	vOFHywFqZI+J2bDqG+shu/EnVzxTby3oIBehm7pgk
X-Gm-Gg: AZFdTZdaiwFGq2jpTt2CeyQwU9misf63C5wtMFb/8tfJUbberADLQRl1E2WpqJH7rUj
	eybYbsGeaXRlhcaVq+AzBaqidYA/sEIAI/YoY6VrxkJ3vGIyxmN6Ne/WyhrTmd684lnCl2YQcQy
	VIjreEHmHXsJ7d8r3sZ0/kasHSqs/K/D+ZqkEapqZCRUvv/ID9DZ/5f8OAHCCUYNnVjpZ8h6KB6
	jHsnKa4ryBkZU6p0yyjfX9AiNp/UD9fah/Z14Dy1+V2KuipR844a5+0jDLU9CbXLQcpN9iaD2i2
	bSC+O+ss1Lf6IteQROPn3DDNNeM9LIW5mRFPoF3PGq2SPav7PtKc2dwLC3BI6GgiUT2KH2y5p7W
	JJmZBPIC3/pKU0Ka5YK/zUzVzgZiGNQa0mGcp2vzjBD30yU5yKvD8oTEZ
X-Received: by 2002:a05:6512:65dc:20b0:5c3:b41c:dbdc with SMTP id
 2adb3069b0e04-5c55aef5cd6mr1405640e87.17.1797617463787; Fri, 18 Dec 2026
 10:11:03 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
 <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net> <20261218-kernig-ringt-alzheimer-d481a59dfc60@brauner>
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org> <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
 <1797613639.94342a57146408d7@kernel.org>
In-Reply-To: <1797613639.94342a57146408d7@kernel.org>
From: Andy Lutomirski <luto@amacapital.net>
Date: Fri, 18 Dec 2026 10:10:51 -0800
X-Gm-Features: Aa3M54phYbgC_XV8kvwHnpgMdhO1iN39LHQ1Wjmxa7nRzzptm7g2pBqcb4QKuaE
Message-ID: <CALCETrUbmDupjCDdCOAXYoOShnkygZu0zpWM0zfQa5+F8OVi9g@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Kees Cook <kees@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org, 
	apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>, 
	Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, linux-kselftest@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 9:26=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>
> On Fri, Dec 18, 2026 at 08:16:21AM -0800, Andy Lutomirski wrote:
> > It's useful because people want to run entire host systems with nnp
> > set but still run non-nnp containers on them.  That needs an escape
> > hatch.
>
> I'd really like to do this without an escape hatch. What I like most
> about NNP is that it's easy to reason about for mere mortals: once it's
> set, neither the task nor anything it ever starts can gain privileges by
> exec. Nobody has to know about user namespaces or LSMs to understand
> that. It's also what we've documented since v3.5 ("cannot be unset"), and
> others build on it. systemd.exec(5) calls it "the simplest and most
> effective way to ensure that a process and its children can never elevate
> privileges again". With CLONE_CLEAR_NNP, all of that gets an "unless",
> and I really don't like it.
>

I do have mixed feelings about it.  OTOH, loosening the rule a bit
might help with adoption, which is a good thing.

> So CLONE_CLEAR_NNP isn't even enough here. Docker and Kubernetes don't
> use user namespaces unless they're asked to, and "docker exec" would need
> a way to clear NNP in setns(), too.

True.

But giving Docker and Kubernetes an escape hatch where the whole host
*except the container manager* has NNP set seems even worse than my
patches...

Would it really kill Docker and Kubernetes to get with the program and
start using userns?  Could we find a different solution?

>
> What's left is rootless containers, since the user's session has NNP. But
> setuid programs only matter there if more than one UID is mapped, and
> newuidmap can't do that with NNP, because it gains its own privileges by
> exec. So the session has to ask a service for the UIDs anyway, such as
> systemd-nsresourced,

True.

> and a service can start the container, too. In the
> test, a small socket-activated one did that: it takes the UID from
> SO_PEERCRED, creates the user namespace, and starts the container in it.

But that requires a sort of outrageous refactoring of the whole
architecture.  I think it's entirely reasonable for a container
manager to delegate the uid mapping to a service.  I think it's not
especially reasonable to delegate the actual creation of the container
to a service.

I wonder if there's a middle ground.  Some ideas:

1. Have nnp-light, which is like nnp except with an escape hatch like
in my patches.  (And maybe this doesn't even need LSM hooks.)

2. Add CAP_CLEAR_NNP_USERNS or something like that, and require that
anyone who wants this feature propagate it to their process that
starts the container.  I don't really like this.

3. Have an actual nice daemon-based escape hatch.  I'm not quite sure
how to structure it, but I can imagine a daemon (with nnp clear)
issuing a token that can be redeemed within the same userns to,
depending on token type, either clear nnp or to create a userns with
nnp cleared.

But I'm still not convinced that my patch, with the smack issue fixed,
is actually a problem.

>
> If it turns out that we must have the flag, then Smack is
> still missing.  It also refuses to change labels on exec with NNP
> (smack_bprm_creds_for_exec()), but only AppArmor and SELinux have the new
> hook. With your patches, a task labeled "Sandbox" that runs a program
> with SMACK64EXEC "Service" gets -EPERM with NNP, but runs as "Service"
> after CLONE_CLEAR_NNP.

Indeed, good catch.
