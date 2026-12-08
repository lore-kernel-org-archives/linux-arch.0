Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752587;
	b=pEeOjkf9ODWMdGXRz7dJV38TfUGxcfB9644uRWitDpT/BR0lQWuvDRrBlYIqySfdoVfN
	 fdT1LO5fDfV61TlmfGwQ+Q2OPqrGaQLwZmxGOoU1S7xOo3cVKvzXJW2thWoUNZzLIji/i
	 EC5zPwCNotIxoK4iPNuSSrKkolVJqhb+7JHr7O9Ca2+yt6FuFJ2+mYWybpDljlh87bqfA
	 lqhaj1sWzfKT2v86zyLzwH2Z65Y/yweh9mj3fHzY3AI7UHNzkv3KSFZEapdUyFcz7aLkE
	 YSSoDGUnIyOeXk9swJ75UdRqbIy1JX/Mf/FTHztE5S/pTawcsYt7pYFXBT6LwIHzkDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GyiqnA2Cfz337WRLyyw1e0UIn7B4MI9mdOvK+1w5r84=;
	b=OI3uR5RuWK9elCLD35NRG1Z7HE161fg0GFkFoqTiFasJBS/Z56kPDt3Um5XIDA6FGa6g
	 JY9/fGq6DaRe6WsGpE3Ive3auBlRNy5PlrONOAq7+3JF/SuxvQugCYCf1xMFdV2yEtol8
	 qtjn2DEoovEXuFX8v5pHKryDdBydW2p3AOGQLMcyPYT9vkyllipYJnsvt7JfPoVnZXdcP
	 NqLWLvjnoeHd2PtnZlkLErtCv2JZBAP1IO4aYg0gTMEnFkV6ZqnPJYoCqmHL0dTACMvHq
	 +Dvow6hWzJlZQf9OKRCfgbhzNou4dzZP17CAsQRRLoCXq+YJDeThdKLaJtHg9RmiwMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDjxZKO4;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC5960A2619
	for <linux-arch@vger.kernel.org>; Tue,  8 Dec 2026 17:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC5960A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDjxZKO4
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-862df509ccbso70529a34.2
        for <linux-arch@vger.kernel.org>; Tue, 08 Dec 2026 09:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752586; x=1797357386; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GyiqnA2Cfz337WRLyyw1e0UIn7B4MI9mdOvK+1w5r84=;
        b=GDjxZKO4F6sTydtcf1KvWBky0ifGUMxP+hijv6yUvOSX9NSOw+tROTqPOsxAN99Kq8
         lVwkLPCxHcooDGxxC9ImAC0tRwSr+KFMYC5SB4YsmteAj8Hv6l7uk7YI15VcxlDLkiDb
         KBd5z5L7Zg+xdXQg/sLBp0kfeMPSnvWPgeyRa7eFiB24zyjYLHgxavBnZVDSIh8jBr6x
         cXJPAbe0aQCgx3iIG7SusPyQ2fcAEWJU5xo8h+MxJ9+u60WuUbhGIycLByTkehgA/0kO
         H36zdnkFR49Gvf4+4H2Q8GzvHEIbIe3AKpNzn1U88erBj+g1b6Vt2g3i5+M5MBLjIWz6
         sQ1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752586; x=1797357386;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GyiqnA2Cfz337WRLyyw1e0UIn7B4MI9mdOvK+1w5r84=;
        b=ZiL9vusOLorImZKdf7+E14SlL9zlR/61cNwo+SPcSxyxUpSGeHiGBu7Oe/lTkIQ04i
         Qvfx1JGwFFyiKbay+PYEnafcYwc2EgPHjixLgJEosJcm8allMSL0nwjRNMG6t5w/bLIE
         zbyQMFawIzTaT7RqGLVFw7wgvdN8Y+L63+uNBnKhhaiQ4qRJFr3lWjk3IDrbGH9l5LZj
         oZj02psH5GZdAVelN6z1Pkg02RDsqae96h/TBVgeVJuDRZBU0QhIpqIx02yz8pfHAcK/
         AcB/CmsI1aIadzs5dSSwd34Z0sPK1jgaTz2bqdY2U5MQBg0kvZ1YshVAQlpBmzMffF9U
         YwzQ==
X-Forwarded-Encrypted: i=1; AL+hErHPxhAPiNS9N1cOE16XwuZl328g/Uz87HriF2QNCNGDnqWivvUio23zeFhGl1nwek3uVhWpTllcpm25@vger.kernel.org
X-Gm-Message-State: APuU4Z8OHAhZg2bmlUzZG1ee8cPxGXtmmXmQaJLg41OfoIdqWBB/V5N4
	3dVGhJkyFvDFAd5yt4XIOS12zT8YSNHBrtwxgnxUHQVUkVm2sG7hmuTv
X-Gm-Gg: AZFdTZcMZ2LHoG+rxp9Q4c0DPy74ry7RgEPJFFwz+eDHOHmGqxlgbUI7/qkRCVNJ2YB
	vAAyWKotm29ysqeka1sVwQcJWN7poFXbsl4HpPQZtO0fGkoz/5avnJETTzBO8v7TKMSLYk/jpXg
	2+hulevufBzwCrxUzMEwXJKNAivz7I2xxD15LM5xSRVnQoRxYp2yLKvc55DGGHbMZv0zXzwVIIj
	XmkqC331P1UUgy2dGnHGP2Nkrh/Owf3flr3x403PjheKJy6Zy95yzGFHVbr9I8jkX2aLldWzPJI
	mZgRfE1KsZKLt+ociax2i4Z1hkDTzxK2QlYWjROAYYtRZTt1aB3mg6y/+4F4z67zx+7rY0f4HJN
	EDyUJ7GWg63ku0WlscQqxVhNsMJTX8kiGosKV4wFrghET8OIYC/OAOW/SoYR1EH7632SSm5RT9S
	1vZHYMLyF42qYI+822D333SCufMBDhTym70XxrWKBFIt2W6FmxBSFyVZCq9z8sR8sL/A8i+stUm
	IIRA8hUKvZZRv+qZ6hzsRF/f/JJoYk0raWyJJ4zKq7eLsEroHMLr9QrRGCiaEEHdVSmaMSSJTFf
	zlvC0d1Zc3c2JhHEpFJICCJOLDjDpRLHHtUZocV036IEI3AqYbY+ei3Ar+lbLnJi1mbh57pUN5g
	fLpFkkk7kJwf62cEMY3qQbtFp2U3ULfdOddO12ESHyyFzm5NWm9ai58d5WlG7lNiLGa/Dc2KFVW
	OrAw1FeX/FizpJbHUEdqhqBlRi2o7HbukXHzS6I4ucoxmMhB0OtdodfUo=
X-Received: by 2002:a05:6830:3114:b0:862:9239:b5f4 with SMTP id 46e09a7af769-8643c40f8d0mr59915a34.28.1796752586175;
        Tue, 08 Dec 2026 09:56:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f835374esm13974647a34.25.2026.12.08.09.56.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:56:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 10:56:12 -0700
Subject: [PATCH 6/7] tty: forward io_uring commands to drivers
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-submit-serial-framed-tx-v1-v1-6-07c7754dbdee@gmail.com>
References: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
In-Reply-To: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

TTY file descriptors share the TTY core file operations, so a TTY driver
cannot expose an io_uring command directly.

Add an optional uring_cmd callback to tty_operations and forward
IORING_OP_URING_CMD requests through it.  Return EOPNOTSUPP when the
driver has no callback, and EIO after a hangup, as most ioctls on a
hung-up TTY do.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/tty_io.c       | 32 ++++++++++++++++++++++++++++++++
 include/linux/tty_driver.h | 13 +++++++++++++
 2 files changed, 45 insertions(+)

diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 43a0cd5734d4..f6fd6737bd92 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -90,6 +90,9 @@
 #include <linux/ppp-ioctl.h>
 #include <linux/proc_fs.h>
 #include <linux/init.h>
+#ifdef CONFIG_IO_URING
+#include <linux/io_uring/cmd.h>
+#endif
 #include <linux/module.h>
 #include <linux/device.h>
 #include <linux/wait.h>
@@ -443,6 +446,14 @@ static long hung_up_tty_compat_ioctl(struct file *file,
 	return cmd == TIOCSPGRP ? -ENOTTY : -EIO;
 }
 
+#ifdef CONFIG_IO_URING
+static int hung_up_tty_uring_cmd(struct io_uring_cmd *cmd,
+				 unsigned int issue_flags)
+{
+	return -EIO;
+}
+#endif
+
 static int hung_up_tty_fasync(int fd, struct file *file, int on)
 {
 	return -ENOTTY;
@@ -456,6 +467,21 @@ static void tty_show_fdinfo(struct seq_file *m, struct file *file)
 		tty->ops->show_fdinfo(tty, m);
 }
 
+#ifdef CONFIG_IO_URING
+static int tty_uring_cmd(struct io_uring_cmd *cmd, unsigned int issue_flags)
+{
+	struct file *file = cmd->file;
+	struct tty_struct *tty = file_tty(file);
+
+	if (tty_paranoia_check(tty, file_inode(file), "tty_uring_cmd"))
+		return -EINVAL;
+	if (!tty->ops->uring_cmd)
+		return -EOPNOTSUPP;
+
+	return tty->ops->uring_cmd(tty, cmd, issue_flags);
+}
+#endif
+
 static const struct file_operations tty_fops = {
 	.read_iter	= tty_read,
 	.write_iter	= tty_write,
@@ -464,6 +490,9 @@ static const struct file_operations tty_fops = {
 	.poll		= tty_poll,
 	.unlocked_ioctl	= tty_ioctl,
 	.compat_ioctl	= tty_compat_ioctl,
+#ifdef CONFIG_IO_URING
+	.uring_cmd	= tty_uring_cmd,
+#endif
 	.open		= tty_open,
 	.release	= tty_release,
 	.fasync		= tty_fasync,
@@ -489,6 +518,9 @@ static const struct file_operations hung_up_tty_fops = {
 	.poll		= hung_up_tty_poll,
 	.unlocked_ioctl	= hung_up_tty_ioctl,
 	.compat_ioctl	= hung_up_tty_compat_ioctl,
+#ifdef CONFIG_IO_URING
+	.uring_cmd	= hung_up_tty_uring_cmd,
+#endif
 	.release	= tty_release,
 	.fasync		= hung_up_tty_fasync,
 };
diff --git a/include/linux/tty_driver.h b/include/linux/tty_driver.h
index 26fd80dc39e2..6492b8aecd5a 100644
--- a/include/linux/tty_driver.h
+++ b/include/linux/tty_driver.h
@@ -238,6 +238,15 @@ enum tty_driver_subtype {
  *
  *	Optional.
  *
+ * @uring_cmd: ``int ()(struct tty_struct *tty, struct io_uring_cmd *cmd,
+ *			 unsigned int issue_flags)``
+ *
+ *	Handle an :c:macro:`IORING_OP_URING_CMD` submitted on a TTY file.
+ *	When %IO_URING_F_NONBLOCK is set, the callback must not sleep. Return
+ *	%-EAGAIN to have io_uring reissue the command from a blocking context.
+ *
+ *	Optional: called only if provided, otherwise %-EOPNOTSUPP is returned.
+ *
  * @set_termios: ``void ()(struct tty_struct *tty, const struct ktermios *old)``
  *
  *	This routine allows the @tty driver to be notified when device's
@@ -468,6 +477,10 @@ struct tty_operations {
 		    unsigned int cmd, unsigned long arg);
 	long (*compat_ioctl)(struct tty_struct *tty,
 			     unsigned int cmd, unsigned long arg);
+#ifdef CONFIG_IO_URING
+	int (*uring_cmd)(struct tty_struct *tty, struct io_uring_cmd *cmd,
+			 unsigned int issue_flags);
+#endif
 	void (*set_termios)(struct tty_struct *tty, const struct ktermios *old);
 	void (*throttle)(struct tty_struct * tty);
 	void (*unthrottle)(struct tty_struct * tty);

-- 
2.53.0

