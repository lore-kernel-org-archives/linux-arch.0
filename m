Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798310139;
	b=Ih3ulEB0Z5umzyx9Baf2FT9QYqBmspwkVzbfMOgbhctqGZ82rI+AOFq/TcOOe4aLWqQZ
	 djkAKISbrHPY4poJoAf2SsBkQI1zijFDktpm/KPi/+hzRRqsmsFWfXsewHxwF/HmjiwgJ
	 TXDUFdbjuYmbkufgWA8uriERw+VtZKFjEYlGGMtdEgpiWFKfL2CiS/QqPpBmdEyPPDmYJ
	 ZC+Qn46LYFWMfokPiuHHanVgCSa760RlqHrhdblM3hXfxKcjkUUcOUSFyBlmCv5cVBN3R
	 HLsK6Mw7DlFwDEWtYYnEO18Nnff/QP+d8pXic1Ve+X8JKT4PQCg7C1npLEaNMyciKtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310139;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3mzvE+JgLy3G2X+UTHPFqmWYsiWcoo4B3Sj+cpixsDk=;
	b=t/pV0It1cwK1tg0zYSQqVHighYL88G/Ia1qiaebuAjyIYKfZuG5wQd+/G63mUNC4ov7e
	 iyn5cEzKzbQI+GCtPh5n4ptIbeZISoXNsGvm79NR+xqL16IljNWT8Wo1+Inwtp0tqZtZm
	 J/qhX+KG01U6FdRrjZgyfn4iqikwlTCv6lU6wL9/fxpAUqRSpYqbYc8N3DFzwHMFmMiNO
	 7GsfPLJA4snFxjFhdjmOKYKYrf0OoM4kYby7cEzwC+POijDIQlMMuhALUYF7VgIG8mmdf
	 YeV4VDzJn9f0BEz0cIKoi1nB3hJJA3lPEK3LTL8nucQ4yK+dR94aqfOeOuf0A8KXA3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MrLoHfoD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0E0606A684;
	Sat, 26 Dec 2026 18:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MrLoHfoD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798310139;
	b=UFKKzm06ISOo7Qripz+C8Yxiqsb1z1/GP0ZsxrXkD+GLDee9dEM0ih2YgXydngkQj+ir
	 X9m3nkdLumQL9GFzgkkAFf4hG2WlxyDazVmQ2b7149rqGquf0s+dIVhhnmx3FuDoHdW0w
	 XwwXlO3CDTgX3BvNvFNBgkIh6NKO4CU5p4uLyMQnQ1cf2Tz4W0w3ZJsY+ohNRjbHXFJw/
	 YNbisuB9Eck461hSRHpNkhtSSQQ8fB54T0XxwI0hIy11fz7v7mGMcAPRkuJk09t2iM63i
	 qOjK5dgNhAQi185PZOnx8ceCuW0vnhhuoPzS/gYKkoxOX0huXStQlCMoo31I5zHDdkA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798310139;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3mzvE+JgLy3G2X+UTHPFqmWYsiWcoo4B3Sj+cpixsDk=;
	b=eC4U5ASx+x2wV623QtXC4H/8rKo1+1lPwVhkbHapLiuWMs4nfKpr1iQ13Xv/ofEcUuWH
	 H6nkSK5eG7BHd5QFAKtt1cSGpYdbf/Z1Mxu+PQvkGAnX/MvPGdNtDe2QcdAVp8UEdJgdR
	 1e5CFwyU2pe0F6TKcYQiViw3z3MBFtNDRsnzAnBKOE3NOe8PE09sSExNKlDEeWoWfx06d
	 EFHHru4lQLSOUSQSCdBWncxEk2NJmCQUeoUpqpO9iqnKT+cd339u4Q54Q+fF97W26fqWJ
	 Rvaz2wt4PcuPlcPfZZ3OyKflRqYxATf1BpH5dbJbBBCqGT/190TcS11OVvK+2/4eqnA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C83B51F000E7;
	Sat, 26 Dec 2026 18:35:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798310139;
	bh=3mzvE+JgLy3G2X+UTHPFqmWYsiWcoo4B3Sj+cpixsDk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MrLoHfoDJeBGMefAoNZ60I8glw7nDAorn+0IpcmqLBlsW4I2cgg3xWvJyiWtS0a6N
	 HlNdHjs94efhbBr51qT2kPYQN9AxGawwe6Rx/GfqRzoE8QDUjBBsbqwHGVZUaf7xs0
	 Gt9kOJwp9ciuV3Amw8iGLyTZiZhym5jWfEAAvMsdj+kdquJwi2klYxo1JNHXx82yar
	 Ol3zoLK8A9QzRwMwY/3iIXHgQhj+cukCfv5dAS+UK8/IL5q+1YJnB8uinaTUHL0gzC
	 +vIRT1mA0dO//C4Uxr/WQzt5kNRIWNVM2hqKuYLNNrQ+vaEYj+m8tFI7sUOMbft9mn
	 QddEAmvLAQd5Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5610057E18;
	Sat, 26 Dec 2026 18:35:38 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:35:20 -0700
Subject: [PATCH v3 6/6] checkpatch: generalize linker script exceptions to
 *.lds.h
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
Message-Id: <20261226-vmlinux-lds-v3-6-245fba1c80de@gmail.com>
References: <20261226-vmlinux-lds-v3-0-245fba1c80de@gmail.com>
In-Reply-To: <20261226-vmlinux-lds-v3-0-245fba1c80de@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Jason Baron <jbaron@akamai.com>, 
 Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
 Aaron Tomlin <atomlin@atomlin.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-arch@vger.kernel.org, 
 linux-modules@vger.kernel.org, Andy Whitcroft <apw@canonical.com>, 
 Joe Perches <joe@perches.com>, Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798310136; l=2722;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=7WhZEuMXeyGe52BTm58oZq+Z5+SVOG6dXA6bEW4ovHU=;
 b=EKSb/8GuAJ8hdhtilf223JUnU7FHgPb2ICbG6iOvTofUWNLns/Aa4K2KqhvDnS0ierLAQ0qet
 OpFMS58kFzUAjwAp+wrLv+EOtSLzDLP0slOWkqwdY4nP3s3UL9UxA7W
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

4 checks in checkpatch.pl special-case linker scripts; 3 match only
/vmlinux.lds.h and 1 matches *.lds.h.  Introduce a single
$is_linker_file = '\.lds\.h$' regex and use it across all 4 (colon
spacing, multi- and single-statement macro checks, and
%maybe_linker_symbol collection).

Suggested-by: Joe Perches <joe@perches.com>
Cc: Andy Whitcroft <apw@canonical.com>
Cc: Joe Perches <joe@perches.com>
Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 scripts/checkpatch.pl | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
index 2e43deadc4a2..b37b52ede8cf 100755
--- a/scripts/checkpatch.pl
+++ b/scripts/checkpatch.pl
@@ -81,7 +81,8 @@ my $git_command ='export LANGUAGE=en_US.UTF-8; git';
 my $tabsize = 8;
 my ${CONFIG_} = "CONFIG_";
 
-my %maybe_linker_symbol; # for externs in c exceptions, when seen in *vmlinux.lds.h
+my $is_linker_file = '\.lds\.h$';
+my %maybe_linker_symbol; # for externs in c exceptions, when seen in *.lds.h
 
 sub help {
 	my ($exitcode) = @_;
@@ -5428,7 +5429,7 @@ sub process {
 				# A colon needs no spaces before when it is
 				# terminating a case value or a label.
 				} elsif ($opv eq ':C' || $opv eq ':L') {
-					if ($ctx =~ /Wx./ and $realfile !~ m@.*\.lds\.h$@) {
+					if ($ctx =~ /Wx./ and $realfile !~ /$is_linker_file/) {
 						if (ERROR("SPACING",
 							  "space prohibited before that '$op' $at\n" . $hereptr)) {
 							$good = rtrim($fix_elements[$n]) . trim($fix_elements[$n + 1]);
@@ -6028,7 +6029,7 @@ sub process {
 # Usually multi-statement macros should be enclosed in a do {} while
 # (0) loop.  Grab the first statement and ensure its the whole macro
 # if its not enclosed in a known good container
-		if ($realfile !~ m@/vmlinux.lds.h$@ &&
+		if ($realfile !~ /$is_linker_file/ &&
 		    $line =~ /^.\s*\#\s*define\s*$Ident(\()?/) {
 			my $ln = $linenr;
 			my $cnt = $realcnt;
@@ -6187,7 +6188,7 @@ sub process {
 
 # check for line continuations outside of #defines, preprocessor #, and asm
 
-		} elsif ($realfile =~ m@/vmlinux.lds.h$@) {
+		} elsif ($realfile =~ /$is_linker_file/) {
 		    $line =~ s/(\w+)/$maybe_linker_symbol{$1}++/ge;
 		    #print "REAL: $realfile\nln: $line\nkeys:", sort keys %maybe_linker_symbol;
 		} else {
@@ -6204,7 +6205,7 @@ sub process {
 # single-statement macros do not need to be enclosed in do while (0) loop,
 # macro should not end with a semicolon
 		if ($perl_version_ok &&
-		    $realfile !~ m@/vmlinux.lds.h$@ &&
+		    $realfile !~ /$is_linker_file/ &&
 		    $line =~ /^.\s*\#\s*define\s+$Ident(\()?/) {
 			my $ln = $linenr;
 			my $cnt = $realcnt;

-- 
2.56.1


