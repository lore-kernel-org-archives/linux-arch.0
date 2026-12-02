Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796195365;
	b=v8Gm9PrZ2QdSRpf63/fbsmh14fHibWSxkyVsLGHkRNd28YupT9yWktSVPovlOuj5ynNz
	 diJamMLr1xTe00u8MbjxD/1ifEKfAgG/c2dUxXNo5XUWUKxMZZQwDNNqd12rJ7kOs77QG
	 foLuIj6HBrg+G24romy2IwFcT7mhK8+ue75U344ASawYCNnNLgiX0xsTRCUCeVry1tqeq
	 luTLzI4IXwSdw0cLlrL28OIEU95Lc54VoRgZ7ucN4dwmHrUkoBwroN2KW5/rZOfQi/404
	 MfRm1l4GB8CZkKHacWpJSULbIbhpS0+FF9OtW/MsIMIYNEORMSbiPlP0zocIIe1hqng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195365;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4Vj9HtxmxlC4JTWRigvxHU0zzzfzLQ0zFmxXnXCPYeQ=;
	b=T1jhDpjUOZIFU+lmpOu9heEsEFeGnYcbo4xn2+5Uz9aHA8m2wQ90mzAxRNx74QzwOgfn
	 vgNaAUqhKFG47KAcHGDbu3mJL1SA2yJgG3CCAxM2AHrA7xB3mKYNZP2awKyys+pZPoG4H
	 H6EdfaXB8YsRA5h3pvlYCUSNDqnE98uJtiW+ryJC9jS70XwTXNMy8DsgJKT0qfs+H4SnO
	 errb9GGHDRKSldbIarOLY4z8jJDWrJzE4FvRO6QDEn6P2Q0l1cKCUsOVVU5ipTOesJAbB
	 EganD3UyscEBkcwfr2x9njhebRAAdlM+wNFXU53MhDb3/OK9ZXb6vXPxcNxUwa3NpiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnQs+6Os;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93382606A33A;
	Wed,  2 Dec 2026 07:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnQs+6Os
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796195365;
	b=Xu5Ksb4p3aYpjozsc0Bku+Bb+ne48K4qZzqblNQXzYmLhSYZ91CQM16czzzSH/Ak1CAq
	 bXB0nkBc79GR/HI8Ka4RnbH6K80rS3fQeNr0ovyJlnOpbv0eHGr31PPqYjivkHf21Np5j
	 pgJbT9Twcq8wcgp3ZBrNCxUuXsjZXY4A8iVgXNYl+GoFDj5dT9Hoxq2SU+HnBKBOwyuLn
	 Lh1XWpbv03EHcHbyJbO+OOCjFPS0Dt0dp2AuUhUN7tJxXCa2vRzEmqxzmhhTGSsbXzSNw
	 8u2dNu7xZo79FahDK5mGejTcdlClEVLMAPj7zYyxM1uIppTusFM6vhH6FOu/LvadOpg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796195365;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4Vj9HtxmxlC4JTWRigvxHU0zzzfzLQ0zFmxXnXCPYeQ=;
	b=DZk5Hq2kwvLGLq3M+mU8ZUUXTLcNk+sOGqz7I+ampDk5yMBScWNCUND+9fSbskdDWeU6
	 OQNpJbVg/uLXxlHLKjnbF3LOVfCGoYLttMT6sIn7u/h/+x3GfF3nc8bpQBL5RJZSLTbS6
	 HRoW83nM0jTvsYnSYKLpRK1cGDMmvum9nkBtBXO034aeKtcH6Nd2m1OEfp/PQGpsfVeVt
	 rBd3HPSx7D80FRTbpvXKRa0e4WFBIxZ/51oH2JvkdYpKEhCgnmT6BBATxT8Nb5RhNfTLA
	 bsCfVZgasfumFixxbAzr8jB+qlobic6y1KzZbb8qv/vYlIaIq5mZIvz/8dyS9Y4NoDw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 45B111F000C1;
	Wed,  2 Dec 2026 07:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796195365;
	bh=4Vj9HtxmxlC4JTWRigvxHU0zzzfzLQ0zFmxXnXCPYeQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UnQs+6OsgWYJAu2kZPFfh28HobbO/faYP+QcBM1DJfwtCHl397148vUw2dXNXDAGw
	 wN3xldPsjdGjgAkdj3Pi9wWvM6PSb3tx2iftAfklobxdnqaYYsRi3vec3XHU4UMRcZ
	 3R+EeesSiVCgIH6Bh9aM/BibAH18uBzPD0GgjkRfwpXI095TDM/iAyNsYDGhnA+wm5
	 n2FOhFZUb373eqIvrtjGv3j0rNOMPa/VyKMONdfqnYyd5xak94z/TZwEOqSaAM7U1+
	 ppWnvKy8LcpOa0yGqr2FYBbFIf1sI33FfTRAZtg7s5uWJmMKpJHsK3tI0Ov8GzrJNv
	 wSbV+eCn1HYtw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C616D4F2C9;
	Wed,  2 Dec 2026 07:09:23 +0000 (UTC)
From: Ishu Brar via B4 Relay <devnull+patches.brar.si@kernel.org>
Date: Wed, 02 Dec 2026 12:39:18 +0530
Subject: [PATCH RFC net-next 2/2] selftests: af_unix: Add test for
 SO_MAX_DGRAM_QLEN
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
Message-Id: <20261202-af-unix-dgram-qlen-v1-2-043723f83d6d@brar.si>
References: <20261202-af-unix-dgram-qlen-v1-0-043723f83d6d@brar.si>
In-Reply-To: <20261202-af-unix-dgram-qlen-v1-0-043723f83d6d@brar.si>
To: Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Arnd Bergmann <arnd@arndb.de>, 
 Kuniyuki Iwashima <kuniyu@google.com>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-arch@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Christian Brauner <brauner@kernel.org>, Ishu Brar <patches@brar.si>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796195361; l=7253;
 i=patches@brar.si; h=from:subject:message-id;
 bh=pb303Q2kUOZ5zsckCiJuGOlVWjbJ7Dl2DRD3xMlpbtg=;
 b=1PUYI+cOYIET3GTVdC3hY2mdXRZJmlfnv134NMd0dondGbq3JVVljc80u1r04BBbpMBgNySF2
 To8tBpDuX9HBqk5f0iWdYmhP3trAbqFmL5+UTjof0HFwgscfZ0y7rNh
X-Developer-Key: i=patches@brar.si; a=ed25519;
 pk=Ds+E23E3ntzjPzuBDyVRkOouclcNI5k75R+N42yJtCk=
X-Endpoint-Received: by B4 Relay for patches@brar.si/default with
 auth_id=1189
X-Original-From: Ishu Brar <patches@brar.si>
Reply-To: patches@brar.si
Content-Transfer-Encoding: 7bit

From: Ishu Brar <patches@brar.si>

Check SO_MAX_DGRAM_QLEN rejects bad values and non-datagram sockets,
limit applies, lowering keeps queued datagrams, raising wakes sender
blocked in send() and one waiting in poll() within 1s, and unprivileged
user can't go above sysctl.

Receiver is bound socket, not socketpair(), receiver whose peer is
sender is exempt from queue limit.

Wakeup cases checked to fail with wake_up call removed from kernel side.

Claude wrote these tests

Signed-off-by: Ishu Brar <patches@brar.si>
---
 tools/testing/selftests/net/af_unix/Makefile     |   1 +
 tools/testing/selftests/net/af_unix/dgram_qlen.c | 243 +++++++++++++++++++++++
 2 files changed, 244 insertions(+)

diff --git a/tools/testing/selftests/net/af_unix/Makefile b/tools/testing/selftests/net/af_unix/Makefile
index fb2e09f0f44b..110cc339598b 100644
--- a/tools/testing/selftests/net/af_unix/Makefile
+++ b/tools/testing/selftests/net/af_unix/Makefile
@@ -6,6 +6,7 @@ cc-option = $(call __cc-option, $(CC),,$(1),$(2))
 CFLAGS += $(KHDR_INCLUDES) -Wall $(call cc-option,-Wflex-array-member-not-at-end)
 
 TEST_GEN_PROGS := \
+	dgram_qlen \
 	diag_uid \
 	scm_inq \
 	scm_pidfd \
diff --git a/tools/testing/selftests/net/af_unix/dgram_qlen.c b/tools/testing/selftests/net/af_unix/dgram_qlen.c
new file mode 100644
index 000000000000..7a5f42339731
--- /dev/null
+++ b/tools/testing/selftests/net/af_unix/dgram_qlen.c
@@ -0,0 +1,243 @@
+// SPDX-License-Identifier: GPL-2.0
+/* SO_MAX_DGRAM_QLEN: per-socket datagram queue length for AF_UNIX. */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <poll.h>
+#include <stdio.h>
+#include <sys/socket.h>
+#include <sys/types.h>
+#include <sys/un.h>
+#include <sys/wait.h>
+#include <time.h>
+#include <unistd.h>
+
+#include "kselftest_harness.h"
+
+#ifndef SO_MAX_DGRAM_QLEN
+#define SO_MAX_DGRAM_QLEN	89
+#endif
+
+FIXTURE(dgram_qlen)
+{
+	struct sockaddr_un addr;
+	socklen_t addrlen;
+	int rcv;
+};
+
+FIXTURE_SETUP(dgram_qlen)
+{
+	/* A bound receiver, not a socketpair: a receiver whose peer is the
+	 * sender is exempt from the queue limit in unix_dgram_sendmsg().
+	 */
+	self->addr.sun_family = AF_UNIX;
+	self->addrlen = offsetof(struct sockaddr_un, sun_path) + 1 +
+		snprintf(self->addr.sun_path + 1,
+			 sizeof(self->addr.sun_path) - 1,
+			 "dgram_qlen.%d", getpid());
+
+	self->rcv = socket(AF_UNIX, SOCK_DGRAM | SOCK_NONBLOCK, 0);
+	ASSERT_LE(0, self->rcv);
+	ASSERT_EQ(0, bind(self->rcv, (struct sockaddr *)&self->addr,
+			  self->addrlen));
+}
+
+FIXTURE_TEARDOWN(dgram_qlen)
+{
+	close(self->rcv);
+}
+
+static int sender(FIXTURE_DATA(dgram_qlen) *self, int flags)
+{
+	int fd = socket(AF_UNIX, SOCK_DGRAM | flags, 0);
+
+	if (fd < 0)
+		return -1;
+	if (connect(fd, (struct sockaddr *)&self->addr, self->addrlen)) {
+		close(fd);
+		return -1;
+	}
+	return fd;
+}
+
+static int set_qlen(int fd, int val)
+{
+	return setsockopt(fd, SOL_SOCKET, SO_MAX_DGRAM_QLEN, &val, sizeof(val));
+}
+
+/* Send 1-byte datagrams until the queue is full; return how many fit. */
+static int fill(int fd)
+{
+	int n = 0;
+
+	while (send(fd, "x", 1, 0) == 1)
+		n++;
+	return errno == EAGAIN ? n : -errno;
+}
+
+static int drain(int fd)
+{
+	char c;
+	int n = 0;
+
+	while (recv(fd, &c, 1, 0) == 1)
+		n++;
+	return n;
+}
+
+/* Milliseconds since @start. */
+static long since_ms(const struct timespec *start)
+{
+	struct timespec now;
+
+	clock_gettime(CLOCK_MONOTONIC, &now);
+	return (now.tv_sec - start->tv_sec) * 1000 +
+	       (now.tv_nsec - start->tv_nsec) / 1000000;
+}
+
+static int sysctl_qlen(void)
+{
+	FILE *f = fopen("/proc/sys/net/unix/max_dgram_qlen", "r");
+	int val = -1;
+
+	if (f) {
+		if (fscanf(f, "%d", &val) != 1)
+			val = -1;
+		fclose(f);
+	}
+	return val;
+}
+
+TEST_F(dgram_qlen, bad_values)
+{
+	int stream = socket(AF_UNIX, SOCK_STREAM, 0);
+
+	ASSERT_EQ(-1, set_qlen(self->rcv, -1));
+	ASSERT_EQ(EINVAL, errno);
+
+	ASSERT_EQ(-1, set_qlen(stream, 4));
+	ASSERT_EQ(ENOPROTOOPT, errno);
+	close(stream);
+}
+
+/* Same off-by-one as the sysctl: a limit of N admits N + 1 datagrams. */
+TEST_F(dgram_qlen, limit_applies)
+{
+	int fd = sender(self, SOCK_NONBLOCK);
+
+	ASSERT_LE(0, fd);
+	ASSERT_EQ(0, set_qlen(self->rcv, 4));
+	ASSERT_EQ(5, fill(fd));
+	close(fd);
+}
+
+TEST_F(dgram_qlen, lower_keeps_queue)
+{
+	int fd = sender(self, SOCK_NONBLOCK);
+
+	ASSERT_LE(0, fd);
+	ASSERT_EQ(0, set_qlen(self->rcv, 8));
+	ASSERT_EQ(9, fill(fd));
+
+	ASSERT_EQ(0, set_qlen(self->rcv, 2));
+	ASSERT_EQ(0, fill(fd));
+	ASSERT_EQ(9, drain(self->rcv));
+	ASSERT_EQ(3, fill(fd));
+	close(fd);
+}
+
+/* Raising the limit must wake a sender blocked in send(), with no recv(). */
+TEST_F(dgram_qlen, raise_wakes_blocked_sender)
+{
+	struct timeval tv = { .tv_sec = 3 };
+	int fd = sender(self, 0), status;
+	pid_t pid;
+
+	ASSERT_LE(0, fd);
+	ASSERT_EQ(0, set_qlen(self->rcv, 2));
+	ASSERT_EQ(0, setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &tv, sizeof(tv)));
+	while (send(fd, "x", 1, MSG_DONTWAIT) == 1)
+		;
+
+	pid = fork();
+	ASSERT_LE(0, pid);
+	if (pid == 0) {
+		struct timespec t;
+		int ret;
+
+		/* Without a wakeup, send() sleeps out the 3 s timeout. */
+		clock_gettime(CLOCK_MONOTONIC, &t);
+		ret = send(fd, "x", 1, 0);
+		ksft_print_msg("send() returned %d after %ld ms\n",
+			       ret, since_ms(&t));
+		_exit(ret == 1 && since_ms(&t) < 1000 ? 0 : 1);
+	}
+
+	usleep(200 * 1000);
+	ASSERT_EQ(0, set_qlen(self->rcv, 100));
+	ASSERT_EQ(pid, waitpid(pid, &status, 0));
+	ASSERT_EQ(0, WEXITSTATUS(status));
+	close(fd);
+}
+
+/* Same for a sender waiting in poll() for POLLOUT. */
+TEST_F(dgram_qlen, raise_wakes_poller)
+{
+	int fd = sender(self, SOCK_NONBLOCK), status;
+	struct pollfd pfd = { .events = POLLOUT };
+	pid_t pid;
+
+	ASSERT_LE(0, fd);
+	ASSERT_EQ(0, set_qlen(self->rcv, 2));
+	ASSERT_EQ(3, fill(fd));
+
+	pid = fork();
+	ASSERT_LE(0, pid);
+	if (pid == 0) {
+		struct timespec t;
+		int ret;
+
+		pfd.fd = fd;
+		clock_gettime(CLOCK_MONOTONIC, &t);
+		ret = poll(&pfd, 1, 3000);
+		ksft_print_msg("poll() returned %d revents %#x after %ld ms\n",
+			       ret, pfd.revents, since_ms(&t));
+		_exit(ret == 1 && (pfd.revents & POLLOUT) &&
+		      since_ms(&t) < 1000 ? 0 : 1);
+	}
+
+	usleep(200 * 1000);
+	ASSERT_EQ(0, set_qlen(self->rcv, 100));
+	ASSERT_EQ(pid, waitpid(pid, &status, 0));
+	ASSERT_EQ(0, WEXITSTATUS(status));
+	close(fd);
+}
+
+/* Without CAP_NET_ADMIN, the sysctl value is the ceiling. */
+TEST_F(dgram_qlen, unprivileged_ceiling)
+{
+	int max = sysctl_qlen(), status;
+	pid_t pid;
+
+	if (geteuid())
+		SKIP(return, "needs root to drop to nobody");
+	ASSERT_LE(0, max);
+
+	pid = fork();
+	ASSERT_LE(0, pid);
+	if (pid == 0) {
+		if (setresuid(65534, 65534, 65534))
+			_exit(10);
+		if (set_qlen(self->rcv, max))
+			_exit(11);
+		if (set_qlen(self->rcv, max + 1) != -1 || errno != EPERM)
+			_exit(12);
+		_exit(0);
+	}
+	ASSERT_EQ(pid, waitpid(pid, &status, 0));
+	ASSERT_EQ(0, WEXITSTATUS(status));
+
+	ASSERT_EQ(0, set_qlen(self->rcv, max + 1));	/* root may */
+}
+
+TEST_HARNESS_MAIN

-- 
2.56.1


