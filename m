Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797200902;
	b=rsQvuQPoh1wo/AmKjVBwfFc2Uh/gdAb5cf4Ce+qGMvJxoc8BSpshHZ8e1DUTcvvpAdb+
	 FuksULL/NtQLkFDH+N0h/z2c+2wp5RyjbeHejNQpCjvrsi3shra3F+X542gk0hGaiasl8
	 Kr4Oo4SFTBVlCvCdeWmL099+WzY/NmDI1yC6o+HHH5NHitzAItwMau1oX3sC5cvqSO+ZQ
	 WhcDTjXi085RMAbI4EGt0R+fkaXH8RlCZElVVEBWJq0JquhvFlhNtGAy8IOkWUVnbx2da
	 UEWRrMhVCSR+0G30hUIpnD0RtpDTJRjhw/8T66R5Ufarck1oC8jQZEGZZ3o6rmoFvyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200902;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:Cc:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=;
	b=l+w9zDXAuMZBrahhy4jvY47myH2Cx10U5R4jPOHSxtitsmFkCUimUzYiM3wzXt3ZjpWJ
	 8ydwRL3L9j0Mr1PNlsCTqq1gzQYfqqPv8foAhXqo7Nx445P57cS5583RJU0BpA4vZyI8v
	 zHW3RVBopw6CJXVNio/uNe3UdtYLheNWyK+J35PDUp6/GlkroUgmgKVGNtoXVzJomXex9
	 ZDl97t5txrbEHmhPknD1J1VS4+qB9pLFMr4AGSLYuferAFrJbs6/9/6V4T6FMvTDkXNBW
	 0W/WXYgO/dwKRZ97DWBMr3cXHJSE5jJrPEYexDyWbLsE8L7q6GeUw4Efx2UysbVOmrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyailCx8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kX3AhNMW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5367E606A329
	for <linux-arch@vger.kernel.org>; Sun, 13 Dec 2026 22:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5367E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyailCx8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kX3AhNMW
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDDD5Iv2225321
	for <linux-arch@vger.kernel.org>; Sun, 13 Dec 2026 22:28:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=; b=AyailCx8kpsvlMlb
	TkAIFO50emn2JETPKzhvEqngFllWua8SvK82fkgVI8j+GrYNg0Toc5fHFuugEH6V
	WbvFo44bcqA2/fNKC0SNBalWZxJL8LN4pj5Sr4Owf4oCoqNa8E5r5jh2mBzhIvKB
	w7vhfZSFCLBb7j+DedeFT0yNn+4WmSDMTBix4XgLvLvo9KpR0xt3KY/kKNupF/C4
	MMfXMR3ZpHbPCqevu5cgH0lI9XBBECcZBECEciyLO2URUZUabpqzwZOKykI71okm
	dyK3OyDa5np95nDtjIRvZ2BACebukCg7KBgIr5h/MDv6C+1eM9PVtS1lHf7RIkRU
	PuKyAA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrkn08-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arch@vger.kernel.org>; Sun, 13 Dec 2026 22:28:19 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55f803d850aso11698761cf.2
        for <linux-arch@vger.kernel.org>; Sun, 13 Dec 2026 14:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797200898; x=1797805698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=;
        b=kX3AhNMWUOQgFBkKQ5Sni+0AlkMxj0rM7uwQgTpgVflp/LHXLKtpRaZfqeOWe/sGgp
         g/u6ScOgpBqfwB670Pp1ko964Vm54/1rfr5Bu6FOUYKDef+iqMUdfftzDDWK9+BAm0vM
         IMF91ATtiXVTsYdDBzObeIbcc+mRkNOwT8a/PHAZq8XrOh3zOn2PV7q8w1i7ye+Ay9l/
         oD03FPobUPbNptevr99M4Oo0XAJgEYTKIyVmQtfJoxpLWDpYxSSanxOhYJuwVpshVh07
         3SW02OYBr2aDXp2QTDuHQ0LR+p/miiuYxFGeEOhPW/m6/ZA6dEMUdj7JZ4GPmkk4Dut0
         Rf0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797200898; x=1797805698;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=;
        b=iRPbOfyZH3+c9JM4NCe07CFFKAr+kvRxDDISR2XzYJPk7a41ka+/gi6Z+Q+U0zeXRX
         gazuKmp2R1YJzAeK0xM43TCTISaeyJXfSbpiKg1lpQibgB0TinXfxC7tULRvaQSW/1jN
         pXUHrttQsZD1Ngpo7lbKianEZP39durFzoR36CP4Rz63qD3UFcNF0rUrYdlJ1mv9htwu
         5rcmJg0gCLYO5QkC4Vrh+c6bV22yZbcBuRuFUeXCsKrJmQS0JxrdF5R621x8DC+fDxFh
         q6fKUdC9pcpIOZ4I16K+qiEnkdAOCKM+CWrEw82cIKSg1QD2Z/Gd2BERsOQhKq8hRzLZ
         S5Qw==
X-Forwarded-Encrypted: i=1; AL+hErH3MOoZZ3eqmyREHKg0rKBw6jW8JpzE9kfZJLTTH9ZapXUCov0+CjwWQbzki7Mb9Q2ZlEesBihMv2D6@vger.kernel.org
X-Gm-Message-State: APuU4Z+PcXBCRReaGMSpJrN887LVb7b2GqBI0QXggrONc8Nn5wGorxOh
	8vg4T5kh/6ixIqgjZ0fjhT6FQReCM1E/8TkvQekfcTIagdlp6/RBg1vPN4N2Kb1m/+UDK8ofKg5
	sNeuzxcGIr8B013gFoP1ao4EoTEBnjh+T5WaXr5jDV7PO2KM47Oui+/dWdysPjtYk
X-Gm-Gg: AZFdTZdPuAjREPaHePjoMaquDYNRqj81YSczoL+AQEunNYnFUwNXRc0Aw2wCPxkFAlm
	etJrFJ8SjPCyTPdzr2Px2ClwXXAVzePn0enPudctjXQK5PspeekyMyKU42eR8TzzdGXAjVfjPVd
	nvrdJ71/L5JISYCTT9e34LUN+y9aFkGGQ8xYxma9a8DD0Z9c4d7qSpQD5f5O4iT2Y5OgPEVkKBs
	jVAyc8wevLgTRDI502rQ1M+zFFCx/kioZt40nh/biJIua2hMszgtYtBlFTF2HETp3tBrcusslHS
	bEObwrqJCGhT1JoSj72AQPn1XqE9RXXcbvPMbQG25Mtnacnn40H5AiMuAh/y3KKnNzahOV4TUI/
	PFeN2HheTQCjvjD/20JIh/qKRYvQh+2aau/GBQOgVwT3AkAnM66A6PFQ9MMFPzjAz09ETKvPcR6
	ZF2IM8R0GWqK/AvpTdEw==
X-Received: by 2002:a05:622a:1646:b0:560:247e:af62 with SMTP id d75a77b69052e-560247eb3fbmr7250761cf.74.1797200898442;
        Sun, 13 Dec 2026 14:28:18 -0800 (PST)
X-Received: by 2002:a05:622a:1646:b0:560:247e:af62 with SMTP id d75a77b69052e-560247eb3fbmr7250241cf.74.1797200897977;
        Sun, 13 Dec 2026 14:28:17 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261266sm6341703f8f.46.2026.12.13.14.28.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 14:28:16 -0800 (PST)
Message-ID: <94e10187-70b9-4aad-8732-80e3e6458a61@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 23:28:13 +0100
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/8] serial: core: add atomic framed transmit execution
Content-Language: en-US
To: James Hilliard <james.hilliard1@gmail.com>, Arnd Bergmann
 <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Richard Henderson <richard.henderson@linaro.org>,
        Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>,
        Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Helge Deller <deller@gmx.de>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Yoshinori Sato <ysato@users.sourceforge.jp>,
        Rich Felker <dalias@libc.org>,
        John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
        "David S. Miller" <davem@davemloft.net>,
        Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>,
        Max Filippov <jcmvbkbc@gmail.com>,
        Alexander Viro <viro@zeniv.linux.org.uk>,
        Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org,
        linux-arch@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-api@vger.kernel.org, io-uring@vger.kernel.org,
        linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org,
        linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        linux-sh@vger.kernel.org, sparclinux@vger.kernel.org,
        linux-fsdevel@vger.kernel.org
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
 <20261210-submit-serial-framed-tx-v1-v2-2-60c1edb6974d@gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-2-60c1edb6974d@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA4OCBTYWx0ZWRfX8Rc8SRcuy9/s
 RawQA7vrOPdLNqPXk439524oiEduqjx/kqXt7LWKBBfOzYVZ56RIhja1cU4ziWGzYd3P6Fq4kDd
 4n94c7I3bqvNiiyOQoJjQAJuUW5tThpOyiu/HmICK7ogFe66rLGZavHuj/EPFTmMYW21s1FQvG4
 eRzpFjrrU+rJvQrDh80TmZV0WjuCuVTK5JEvrIPS3W1oxaRy4ldYAzcm50LINsPPhomnSKv/66f
 vHmsAICj0ybsCdAUH7IJ5vqJ6LN7l0NkOHJGL9Fn1OqtYLxahutX6NUd3PtsincTb4yfJJdLgBI
 P4Z5W4nDAqAXZKfBisI95ufU4Ridib3FepqGQHpUNcp2l0kGfYUZDZBi3jytq04/Bi6uLCy8oyI
 pKLaLr8gW6A8icr1mjn5TxerBuDYJejmmLPUuQu9d1w+zqIcbOeskmsOg25g+aUuCjHG5DB+5Xy
 oJl1E7burle8v0Ed3GA==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1f1c04 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=j-Tuh90M1zDYSXcz0NgA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: 12BV8DxUWU4iN3_jJ1In_sRrTLkMGZWM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA4OCBTYWx0ZWRfX8cN0xRRfIDQ/
 sXCIiaS/W92PJHoRHdRShXkOSr3mZE6x4aOZjqbvTaQHoAKaACxnxLdMxodvA3tfM1pipRPDe4L
 cWvW4H65acCNin9YuHrp0rAYB4GlCQI=
X-Proofpoint-ORIG-GUID: 12BV8DxUWU4iN3_jJ1In_sRrTLkMGZWM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1011 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130088

Hi James,

On 10/12/26 20:28, James Hilliard wrote:
> Ordinary TTY writes do not reserve a UART through physical transmitter
> completion. They cannot express a group of indivisible frames separated
> by wire-idle intervals.
> 
> Require a writable file for transmission. Copy and validate the bounded
> descriptor array and payload before taking the TTY writer lock so a
> user fault cannot hold off ordinary writers. Serialize the hardware
> operation with ordinary writes, termios changes and port removal.
> 
> Drain earlier output, reserve TX and let the driver release the line
> before the first guard. Reserve time using the driver's start reference:
> when the first byte cannot be timestamped, the minimum interval begins
> at transmitter-empty. Count a frame only after the transmitter is empty
> and the requested guard has elapsed. Defer priority characters until
> the message ends. If the hardware cannot reach a safe boundary, report
> I/O failure and retain TX ownership until shutdown rather than appending
> ordinary output to an incomplete frame.
> 
> Provide driver hooks to commit a complete frame and to bracket RS-485
> direction changes. Export the TTY write serialization helpers for
> modular serial core.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>   drivers/tty/serial/serial_core.c | 629 ++++++++++++++++++++++++++++++++++++++-

Too big to be reviewed (at least by a regular human).

Splitting suggestion (also helping bisectablity):

- export the tty writer lock helpers
- serial tX reservation (most important change)
- framed TX caps reported
- framed msg validation
- transmit framed msg
- RS-485 support for framed TX

>   drivers/tty/tty.h                |   3 -
>   drivers/tty/tty_io.c             |   8 +
>   include/linux/serial_core.h      |  68 +++++
>   include/linux/tty.h              |   3 +
>   5 files changed, 694 insertions(+), 17 deletions(-)

