Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952957;
	b=XgZEcsrw/pnMhf5o2lvYVgZVR3x4zgbK7Zu0bV6UOXOuw1S3nDeYOhdfRny36PXZf/3W
	 Qf1EB8dRP7E6QXS16sRXTQSFnIqwFI1YGx3nxoBuguBvk10Bu9B1z2AMlaY69MgzbLoy1
	 4i/s1RC9kka9G0VjpsC4RR77vkXUA2+4AVnM03IkptxV/rAW4n6d+L8H86nvnDG32w3z3
	 Q52sylq6td93t8iWr3mxgSU5N6eCus4ytjFH1scqz23i1B/ilDAUjhBu03YkBJQc4rTBP
	 b8AOxE5D1LCN+0VfjElTFLA30dCaxlYzyNY3l57P7r+/huyHr1V6fqoKSU7iokI9mqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Content-Type:
	 Message-ID:Date:MIME-Version:User-Agent:Content-Language:To:From:
	 Subject;
	bh=TgFSvHHG7WsdjtqPiXMbHdfGK/UbwWUzLBRwH8hpzqs=;
	b=Y8PxsNKtkfeV6wi7wHE2rFvFD27t5+OPGb3qFQVJJ5uX1mMYYWataHl6cGaNghNi0IXt
	 a494pS1ckyW1p9sHNeebIjq6ygnfDOEEOpmfk72OAZ1EVZ+YDjekhCxf16N789hzYCQK3
	 aG5wahV0y/yY8ZHvlvc6MqsHBocME+57DmH8+kudLBkuEfNHXT6lITiwoJH+B9+wXDEZG
	 ggWfUL5RmZWwCrYHmeofXjVoBzhMIK1+847oG1DB8pGtutpFoFFrFAWni2eTF4VBGAlwU
	 FEiVlB9gKl1IPNyTueajyE0Xk459qcmIhM6RLpbmXamy8iIEhReTyTqiIzlrszHhsLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=draigBrady.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfGLeTIw;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6E0606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 15:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF6E0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=draigBrady.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfGLeTIw
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so8767775e9.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 07:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952954; x=1798557754; darn=vger.kernel.org;
        h=subject:from:to:content-language:user-agent:mime-version:date
         :message-id:content-type:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TgFSvHHG7WsdjtqPiXMbHdfGK/UbwWUzLBRwH8hpzqs=;
        b=zfGLeTIw98/xkWdeFt9zJmy9XnYt2pWh8Gsk5Ujl50TLNpCNDxCmaR3VbFqD9S1UmT
         5h6pm0NcwMpcK3vhFlTrEusQpMyVYFHB7cZUNi8kUL/4yLMQKoVKvYwatdHx7rWuuXYO
         +YOpNLX6tbsw+31cGzUVfy1GSMZZL8aBQ74qFeQq1YwaiX0EaUUszBmX7JMUo+meKfkY
         pumtmds4rPaJ5Dw8I8nYJV55CX5zpzzOITmpdzQb2h1Ii6gZPftcA4Rfnb0GKbO007Lg
         kUdDeip8DCfK5WIWYsrtGLmdingEPKReZihHU+fqRmlKfPgrey8uMScv1fUrZK4Qg98p
         Vytg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952954; x=1798557754;
        h=subject:from:to:content-language:user-agent:mime-version:date
         :message-id:content-type:sender:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TgFSvHHG7WsdjtqPiXMbHdfGK/UbwWUzLBRwH8hpzqs=;
        b=HE8ZCGRdz5tvYIoecaYzZudIiiN6l+LAmdIfdvhxCbx/oldA+Xqu+J5sLRzlcDHcy6
         gWy0QGOyH3o4agEh3ZTxcZkdY/6X8yAviIrCSvKbWFFuX33UvL7itSLCIekuI/hMk0U+
         k75uOIjna1L2+ORudNuugHD7h18h6qcC9pII1k8C3PV7R5A71SVqRa/So9Q5u0NvQqHi
         pAFek8lmp7Hs64im+4RRNaTEB3xP660cAIhGftUF09XK5jDRbxYV2n7xaJll3t2+cLl8
         C1XTNgI8GWz/kqA7pLxrp8xm2INFEsZ+BuOt9WoDJsrwiKF+E/KXo/jJoUVrAHJjjo5N
         rB6A==
X-Gm-Message-State: AB4q+uHJ6Yfuu/InN8mE+EGalwRzrBuG02o+nGPHrblyRLXrzr564Isw
	xtUWsPGmDUX8WLNONTkyvLfzTJtK8S84GUi44O+FdrPXScIpp//7L+H4uEbJOw==
X-Gm-Gg: AZFdTZdPDMI5L7tIvzqnmgI9OVUs/9ptgZC/ZdWWRwZBAYcm0DUwzFexISk7m97n2WQ
	flhFeqaHKEEjquW5KIWK4Mt2Ci4kM8jheCZPIlJfy1QUIcunBXWUc9q++77fIDrpqzaQat88koK
	5nSv3LrsCVWLZh96FsDPag//82A5YifS9dCWTItossL7RfOYacSyhSN7OFvJLrvwlb0NtlhO60N
	BPsbo9pj6ngWm0HlxjnHrmAymC+qA2y4M39CA/dhH9P3GQxj0os6gW/PW7pEyjs+0xWP2Nxl9Q4
	NfQC8urBTgeYfU8FVf0QDl1CYgtYShb3MRiAyt/OEw7ZOR2aO0XpgqkFQmoq9dPOTuzp2WuM2wU
	vP5g2vk6uV6EjBvSoDyS/hw25vrDxPc4jxCdD69P4ksE49/lqxsoygEIWtZIpz20sKATiUYnQ1g
	ojyrAZF8Ql/qa8iJKEDPGv7zA3m2N2Mvv7cuSv3buehzT7H4Hy+vlNRM28RMUyFTkKgbAM154pB
	1cl5lWClTOIt96VkDcWBysFlVzY42F4Dy7nA77yUcst0QY2foqO9Utw77/27QaMqH2oo6H0nxWh
	l5Bv/69gUPuMaMhfavCb9iu2ngyEQHhcMH/9Neu7flTy3ejy5+fmo079b2hM9JX5ncSYuFhpByY
	PC1DTXJIY0/4l8B6T8GQVJAmqFoseedVr0Z1VO7v/GSU0vE55wg==
X-Received: by 2002:a05:600c:4e86:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bdcf8aa528mr48859665e9.17.1797952953651;
        Tue, 22 Dec 2026 07:22:33 -0800 (PST)
Received: from [192.168.1.31] (86-44-210-62-dynamic.agg2.lod.rsl-rtd.eircom.net. [86.44.210.62])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa57fd65sm5286856f8f.45.2026.12.22.07.22.32
        for <linux-fsdevel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 07:22:33 -0800 (PST)
Sender: =?UTF-8?Q?P=C3=A1draig_Brady?= <pixelbeat@gmail.com>
Content-Type: multipart/mixed; boundary="------------wLVNn0oVmgysFNgd3B30RSJb"
Message-ID: <4e39a899-1f43-4a2e-84da-ddb6c8748a16@draigBrady.com>
Date: Tue, 22 Dec 2026 15:22:32 +0000
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Content-Language: en-US
To: Linux FS Devel <linux-fsdevel@vger.kernel.org>
From: =?UTF-8?Q?P=C3=A1draig_Brady?= <P@draigBrady.com>
Subject: dcache: keep negative dentries from pinning removed directories

This is a multi-part message in MIME format.
--------------wLVNn0oVmgysFNgd3B30RSJb
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

I noticed this when running coreutils tests, where we noticed
occasionally that inotify delete events for removed dirs never arrived.
Specifically the following can repro (though not on tmpfs, as there,
ordinary negative dentries are discarded):

   wget https://ftp.gnu.org/gnu/coreutils/coreutils-9.12.tar.gz
   ./configure --quiet && make -j $(nproc)
   while
     make TESTS=tests/tail/inotify-dir-recreate.sh SUBDIRS=. check
   do :; done

The failure happened about 4 in 100 runs in my testing.

I've attached a patch but have not tested it, and it should only be
treated as a point of discussion from my reading of the code.

cheers,
Padraig
--------------wLVNn0oVmgysFNgd3B30RSJb
Content-Type: text/x-patch; charset=UTF-8;
 name="0001-dcache-keep-negative-dentries-from-pinning-removed-d.patch"
Content-Disposition: attachment;
 filename*0="0001-dcache-keep-negative-dentries-from-pinning-removed-d.pa";
 filename*1="tch"
Content-Transfer-Encoding: base64

RnJvbSBmMWMwODU1YzVkNDAyYTA4MGU5Mzg4MjUwNTc2M2QyZTc3MjE5M2YyIE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiA9P1VURi04P3E/UD1DMz1BMWRyYWlnPTIwQnJhZHk/
PSA8UEBkcmFpZ0JyYWR5LmNvbT4KRGF0ZTogVHVlLCAyMiBEZWMgMjAyNiAxNDo0OTozMyAr
MDAwMApTdWJqZWN0OiBbUEFUQ0hdIGRjYWNoZToga2VlcCBuZWdhdGl2ZSBkZW50cmllcyBm
cm9tIHBpbm5pbmcgcmVtb3ZlZAogZGlyZWN0b3JpZXMKClJlbW92aW5nIGEgZGlyZWN0b3J5
IHdpdGggcm0gLXIgY2FuIGxlYXZlIHRhaWwgLUYgd2FpdGluZyBpbmRlZmluaXRlbHkKZm9y
IElOX0RFTEVURV9TRUxGIG9uIHRoZSBkaXJlY3RvcnkuIEEgdHJhY2Ugb2YgdGhlIGNvcmV1
dGlscyB0ZXN0CnRlc3RzL3RhaWwvaW5vdGlmeS1kaXItcmVjcmVhdGUuc2ggc2hvd2VkIHRh
aWwgeWllbGRpbmcgaW4gZHB1dCgpCmR1cmluZyBhIGZhaWxlZCBsb29rdXAgd2hpbGUgcm0g
ZmluaXNoZWQgcmVtb3ZpbmcgdGhlIGRpcmVjdG9yeS4KUmVjbGFpbWluZyBjYWNoZWQgZGVu
dHJpZXMgdGhlbiB0cmlnZ2VyZWQgdGhlIG1pc3Npbmcgbm90aWZpY2F0aW9uLgoKQSBsb29r
dXAgY2FuIGRyb3AgdGhlIGRpcmVjdG9yeSdzIGlfcndzZW0gd2hpbGUgaXQgc3RpbGwgaG9s
ZHMgYQpyZWZlcmVuY2UgdG8gYSBuZWdhdGl2ZSBjaGlsZC4gSWYgcm1kaXIgcnVucyBhdCB0
aGlzIHBvaW50LCB0aGUgZGNhY2hlCndhbGsgc2tpcHMgdGhlIGJ1c3kgY2hpbGQuIFRoZSBm
aW5hbCBkcHV0KCkgY2FuIHRoZW4gY2FjaGUgdGhlIG5lZ2F0aXZlCmRlbnRyeSwga2VlcGlu
ZyB0aGUgcmVtb3ZlZCBkaXJlY3RvcnkgYWxpdmUgdW50aWwgcmVjbGFpbS4KCk1hcmsgYnVz
eSBuZWdhdGl2ZSBjaGlsZHJlbiBEQ0FDSEVfRE9OVENBQ0hFIHVuZGVyIGRfbG9jayBkdXJp
bmcgdGhlCmV4aXN0aW5nIHdhbGsgYWZ0ZXIgYSBzdWNjZXNzZnVsIHJtZGlyIG9yIGEgcmVu
YW1lIHRoYXQgcmVwbGFjZXMgYQpkaXJlY3RvcnkuIFRoaXMgbGV0cyB0aGUgbGFzdCBkcHV0
KCkgZGlzY2FyZCB0aGUgY2hpbGQgd2l0aG91dCBjaGFuZ2luZwp0aGUgbGlmZXRpbWUgb2Yg
YW4gb3BlbiBkaXJlY3Rvcnkgb3IgYWRkaW5nIHdvcmsgdG8gdGhlIGxvb2t1cCBwYXRoLgot
LS0KIGZzL2RjYWNoZS5jICAgfCAzMyArKysrKysrKysrKysrKysrKysrKysrKysrKystLS0t
LS0KIGZzL2ludGVybmFsLmggfCAgMSArCiBmcy9uYW1laS5jICAgIHwgIDQgKystLQogMyBm
aWxlcyBjaGFuZ2VkLCAzMCBpbnNlcnRpb25zKCspLCA4IGRlbGV0aW9ucygtKQoKZGlmZiAt
LWdpdCBhL2ZzL2RjYWNoZS5jIGIvZnMvZGNhY2hlLmMKaW5kZXggYzQyN2Y2ZWQ0ZTY2Li5i
NzkyNWM5ZDY2MGMgMTAwNjQ0Ci0tLSBhL2ZzL2RjYWNoZS5jCisrKyBiL2ZzL2RjYWNoZS5j
CkBAIC0xNzU0LDYgKzE3NTQsMjIgQEAgc3RhdGljIGVudW0gZF93YWxrX3JldCBzZWxlY3Rf
Y29sbGVjdCh2b2lkICpfZGF0YSwgc3RydWN0IGRlbnRyeSAqZGVudHJ5KQogCXJldHVybiBy
ZXQ7CiB9CiAKK3N0YXRpYyBlbnVtIGRfd2Fsa19yZXQgc2VsZWN0X2NvbGxlY3Rfcm1kaXIo
dm9pZCAqX2RhdGEsIHN0cnVjdCBkZW50cnkgKmRlbnRyeSkKK3sKKwlzdHJ1Y3Qgc2VsZWN0
X2RhdGEgKmRhdGEgPSBfZGF0YTsKKworCS8qCisJICogQSBsb29rdXAgY2FuIHN0aWxsIGhv
bGQgYSBuZWdhdGl2ZSBjaGlsZCBhZnRlciBkcm9wcGluZyB0aGUKKwkgKiBkaXJlY3Rvcnkn
cyBpX3J3c2VtLiBDYWNoaW5nIGl0IG9uIHRoZSBsYXN0IGRwdXQoKSB3b3VsZCBwaW4KKwkg
KiB0aGUgcmVtb3ZlZCBkaXJlY3RvcnkgYW5kIGRlbGF5IElOX0RFTEVURV9TRUxGIHVudGls
IHJlY2xhaW0uCisJICovCisJaWYgKGRlbnRyeS0+ZF9wYXJlbnQgPT0gZGF0YS0+c3RhcnQg
JiYgZF9pc19uZWdhdGl2ZShkZW50cnkpICYmCisJICAgIGRlbnRyeS0+ZF9sb2NrcmVmLmNv
dW50ID4gMCkKKwkJZGVudHJ5LT5kX2ZsYWdzIHw9IERDQUNIRV9ET05UQ0FDSEU7CisKKwly
ZXR1cm4gc2VsZWN0X2NvbGxlY3QoX2RhdGEsIGRlbnRyeSk7Cit9CisKIHN0YXRpYyBlbnVt
IGRfd2Fsa19yZXQgc2VsZWN0X2NvbGxlY3RfdW1vdW50KHZvaWQgKl9kYXRhLCBzdHJ1Y3Qg
ZGVudHJ5ICpkZW50cnkpCiB7CiAJaWYgKGRlbnRyeS0+ZF9mbGFncyAmIERDQUNIRV9QRVJT
SVNURU5UKSB7CkBAIC0xODAxLDExICsxODE3LDEyIEBAIHN0YXRpYyBlbnVtIGRfd2Fsa19y
ZXQgc2VsZWN0X2NvbGxlY3QyKHZvaWQgKl9kYXRhLCBzdHJ1Y3QgZGVudHJ5ICpkZW50cnkp
CiAvKioKICAqIHNocmlua19kY2FjaGVfdHJlZSAtIHBydW5lIGRjYWNoZQogICogQHBhcmVu
dDogcGFyZW50IG9mIGVudHJpZXMgdG8gcHJ1bmUKLSAqIEBmb3JfdW1vdW50OiB0cnVlIGlm
IHdlIHdhbnQgdG8gdW5waW4gdGhlIHBlcnNpc3RlbnQgb25lcworICogQGNvbGxlY3Q6IGNh
bGxiYWNrIHRvIHNlbGVjdCBkZW50cmllcyBvbiB0aGUgZmlyc3QgcGFzcwogICoKICAqIFBy
dW5lIHRoZSBkY2FjaGUgdG8gcmVtb3ZlIHVudXNlZCBjaGlsZHJlbiBvZiB0aGUgcGFyZW50
IGRlbnRyeS4KICAqLwotc3RhdGljIHZvaWQgc2hyaW5rX2RjYWNoZV90cmVlKHN0cnVjdCBk
ZW50cnkgKnBhcmVudCwgYm9vbCBmb3JfdW1vdW50KQorc3RhdGljIHZvaWQgc2hyaW5rX2Rj
YWNoZV90cmVlKHN0cnVjdCBkZW50cnkgKnBhcmVudCwKKwkJCSAgICAgICBlbnVtIGRfd2Fs
a19yZXQgKCpjb2xsZWN0KSh2b2lkICosIHN0cnVjdCBkZW50cnkgKikpCiB7CiAJZm9yICg7
OykgewogCQlzdHJ1Y3QgY29tcGxldGlvbl9saXN0IHdhaXQ7CkBAIC0xODEzLDggKzE4MzAs
NyBAQCBzdGF0aWMgdm9pZCBzaHJpbmtfZGNhY2hlX3RyZWUoc3RydWN0IGRlbnRyeSAqcGFy
ZW50LCBib29sIGZvcl91bW91bnQpCiAJCXN0cnVjdCBzZWxlY3RfZGF0YSBkYXRhID0geyAu
c3RhcnQgPSBwYXJlbnQgfTsKIAogCQlJTklUX0xJU1RfSEVBRCgmZGF0YS5kaXNwb3NlKTsK
LQkJZF93YWxrKHBhcmVudCwgJmRhdGEsCi0JCQlmb3JfdW1vdW50ID8gc2VsZWN0X2NvbGxl
Y3RfdW1vdW50IDogc2VsZWN0X2NvbGxlY3QpOworCQlkX3dhbGsocGFyZW50LCAmZGF0YSwg
Y29sbGVjdCk7CiAKIAkJaWYgKCFsaXN0X2VtcHR5KCZkYXRhLmRpc3Bvc2UpKSB7CiAJCQlz
aHJpbmtfZGVudHJ5X2xpc3QoJmRhdGEuZGlzcG9zZSk7CkBAIC0xODU5LDEwICsxODc1LDE1
IEBAIHN0YXRpYyB2b2lkIHNocmlua19kY2FjaGVfdHJlZShzdHJ1Y3QgZGVudHJ5ICpwYXJl
bnQsIGJvb2wgZm9yX3Vtb3VudCkKIAogdm9pZCBzaHJpbmtfZGNhY2hlX3BhcmVudChzdHJ1
Y3QgZGVudHJ5ICpwYXJlbnQpCiB7Ci0Jc2hyaW5rX2RjYWNoZV90cmVlKHBhcmVudCwgZmFs
c2UpOworCXNocmlua19kY2FjaGVfdHJlZShwYXJlbnQsIHNlbGVjdF9jb2xsZWN0KTsKIH0K
IEVYUE9SVF9TWU1CT0woc2hyaW5rX2RjYWNoZV9wYXJlbnQpOwogCit2b2lkIHNocmlua19k
Y2FjaGVfZm9yX3JtZGlyKHN0cnVjdCBkZW50cnkgKnBhcmVudCkKK3sKKwlzaHJpbmtfZGNh
Y2hlX3RyZWUocGFyZW50LCBzZWxlY3RfY29sbGVjdF9ybWRpcik7Cit9CisKIHN0YXRpYyBl
bnVtIGRfd2Fsa19yZXQgdW1vdW50X2NoZWNrKHZvaWQgKl9kYXRhLCBzdHJ1Y3QgZGVudHJ5
ICpkZW50cnkpCiB7CiAJLyogaXQgaGFzIGJ1c3kgZGVzY2VuZGVudHM7IGNvbXBsYWluIGFi
b3V0IHRob3NlIGluc3RlYWQgKi8KQEAgLTE4ODcsNyArMTkwOCw3IEBAIHN0YXRpYyBlbnVt
IGRfd2Fsa19yZXQgdW1vdW50X2NoZWNrKHZvaWQgKl9kYXRhLCBzdHJ1Y3QgZGVudHJ5ICpk
ZW50cnkpCiAKIHN0YXRpYyB2b2lkIGRvX29uZV90cmVlKHN0cnVjdCBkZW50cnkgKmRlbnRy
eSkKIHsKLQlzaHJpbmtfZGNhY2hlX3RyZWUoZGVudHJ5LCB0cnVlKTsKKwlzaHJpbmtfZGNh
Y2hlX3RyZWUoZGVudHJ5LCBzZWxlY3RfY29sbGVjdF91bW91bnQpOwogCWRfd2FsayhkZW50
cnksIGRlbnRyeSwgdW1vdW50X2NoZWNrKTsKIAlzcGluX2xvY2soJmRlbnRyeS0+ZF9sb2Nr
KTsKIAlfX2RfZHJvcChkZW50cnkpOwpkaWZmIC0tZ2l0IGEvZnMvaW50ZXJuYWwuaCBiL2Zz
L2ludGVybmFsLmgKaW5kZXggOWI5ZjlmM2E0ZTBiLi42ZGUwNmRjYzI4ZjAgMTAwNjQ0Ci0t
LSBhL2ZzL2ludGVybmFsLmgKKysrIGIvZnMvaW50ZXJuYWwuaApAQCAtMjMzLDYgKzIzMyw3
IEBAIGV4dGVybiBzdHJ1Y3QgZGVudHJ5ICogZF9hbGxvY19wc2V1ZG8oc3RydWN0IHN1cGVy
X2Jsb2NrICosIGNvbnN0IHN0cnVjdCBxc3RyICopCiBleHRlcm4gY2hhciAqc2ltcGxlX2Ru
YW1lKHN0cnVjdCBkZW50cnkgKiwgY2hhciAqLCBpbnQpOwogZXh0ZXJuIHZvaWQgZHB1dF90
b19saXN0KHN0cnVjdCBkZW50cnkgKiwgc3RydWN0IGxpc3RfaGVhZCAqKTsKIGV4dGVybiB2
b2lkIHNocmlua19kZW50cnlfbGlzdChzdHJ1Y3QgbGlzdF9oZWFkICopOwordm9pZCBzaHJp
bmtfZGNhY2hlX2Zvcl9ybWRpcihzdHJ1Y3QgZGVudHJ5ICpwYXJlbnQpOwogZXh0ZXJuIHZv
aWQgc2hyaW5rX2RjYWNoZV9mb3JfdW1vdW50KHN0cnVjdCBzdXBlcl9ibG9jayAqKTsKIGV4
dGVybiBzdHJ1Y3QgZGVudHJ5ICpfX2RfbG9va3VwKGNvbnN0IHN0cnVjdCBkZW50cnkgKiwg
Y29uc3Qgc3RydWN0IHFzdHIgKik7CiBleHRlcm4gc3RydWN0IGRlbnRyeSAqX19kX2xvb2t1
cF9yY3UoY29uc3Qgc3RydWN0IGRlbnRyeSAqcGFyZW50LApkaWZmIC0tZ2l0IGEvZnMvbmFt
ZWkuYyBiL2ZzL25hbWVpLmMKaW5kZXggZGUwYjcxZGQzNzM0Li4wOTQ1MGMyMmY0NjQgMTAw
NjQ0Ci0tLSBhL2ZzL25hbWVpLmMKKysrIGIvZnMvbmFtZWkuYwpAQCAtNTYzNiw3ICs1NjM2
LDcgQEAgaW50IHZmc19ybWRpcihjb25zdCBzdHJ1Y3QgbW50X2lkbWFwICppZG1hcCwgc3Ry
dWN0IGlub2RlICpkaXIsCiAJaWYgKGVycm9yKQogCQlnb3RvIG91dDsKIAotCXNocmlua19k
Y2FjaGVfcGFyZW50KGRlbnRyeSk7CisJc2hyaW5rX2RjYWNoZV9mb3Jfcm1kaXIoZGVudHJ5
KTsKIAlkZW50cnktPmRfaW5vZGUtPmlfZmxhZ3MgfD0gU19ERUFEOwogCWRvbnRfbW91bnQo
ZGVudHJ5KTsKIAlkZXRhY2hfbW91bnRzKGRlbnRyeSk7CkBAIC02MzM3LDcgKzYzMzcsNyBA
QCBpbnQgdmZzX3JlbmFtZShzdHJ1Y3QgcmVuYW1lZGF0YSAqcmQpCiAKIAlpZiAoIShmbGFn
cyAmIFJFTkFNRV9FWENIQU5HRSkgJiYgdGFyZ2V0KSB7CiAJCWlmIChpc19kaXIpIHsKLQkJ
CXNocmlua19kY2FjaGVfcGFyZW50KG5ld19kZW50cnkpOworCQkJc2hyaW5rX2RjYWNoZV9m
b3Jfcm1kaXIobmV3X2RlbnRyeSk7CiAJCQl0YXJnZXQtPmlfZmxhZ3MgfD0gU19ERUFEOwog
CQl9CiAJCWRvbnRfbW91bnQobmV3X2RlbnRyeSk7Ci0tIAoyLjU2LjEKCg==

--------------wLVNn0oVmgysFNgd3B30RSJb--
